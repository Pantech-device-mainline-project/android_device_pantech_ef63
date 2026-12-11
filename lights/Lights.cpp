/*
 * Copyright (C) 2026 The LineageOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#define LOG_TAG "lights-ef63"

#include "Lights.h"

#include <dirent.h>
#include <unistd.h>

#include <android-base/file.h>
#include <android-base/logging.h>
#include <android-base/parseint.h>
#include <android-base/strings.h>

using ::android::base::ParseInt;
using ::android::base::ReadFileToString;
using ::android::base::Trim;
using ::android::base::WriteStringToFile;

namespace aidl {
namespace android {
namespace hardware {
namespace light {

namespace {

constexpr const char* kBacklightClass = "/sys/class/backlight";

// The key backlight of the TC370 touch keys: on or off
constexpr const char* kButtons = "/sys/class/leds/button-backlight/brightness";

/*
 * The front indicator: the red, green and blue LEDs of the PM8941 LPG, 0 to
 * 511. The kernel cycles them through a rainbow while booting until the
 * first write here.
 */
constexpr const char* kIndicator[] = {"red", "green", "blue"};
constexpr int kIndicatorMax = 511;

// The weights, in percent, that make the mix of the three LEDs white
constexpr int kWeight[] = {43, 100, 93};

bool writeStr(const std::string& path, const std::string& value) {
    if (!WriteStringToFile(value, path)) {
        PLOG(ERROR) << "Failed to write " << value << " to " << path;
        return false;
    }
    return true;
}

bool writeInt(const std::string& path, int value) {
    return writeStr(path, std::to_string(value));
}

/*
 * The timer trigger makes delay_on and delay_off as it is set, and ueventd
 * hands them to us on the change event that follows: give it a moment.
 */
bool writeIntWhenReady(const std::string& path, int value) {
    for (int i = 0; i < 50; i++) {
        if (access(path.c_str(), W_OK) == 0) break;
        usleep(10000);
    }
    return writeInt(path, value);
}

std::string ledPath(const char* led, const char* attr) {
    return std::string("/sys/class/leds/") + led + "/" + attr;
}

bool isLit(const HwLightState& state) {
    return state.color & 0x00ffffff;
}

// Brightness of an ARGB color, the alpha scaling the color as the framework intends
uint32_t argbToBrightness(uint32_t color) {
    uint32_t alpha = (color >> 24) & 0xff;
    uint32_t red = (color >> 16) & 0xff;
    uint32_t green = (color >> 8) & 0xff;
    uint32_t blue = color & 0xff;

    if (alpha != 0xff) {
        red = red * alpha / 0xff;
        green = green * alpha / 0xff;
        blue = blue * alpha / 0xff;
    }
    return (77 * red + 150 * green + 29 * blue) >> 8;
}

// The first backlight device, as the panel driver registers it, if any
std::string findBacklight() {
    std::unique_ptr<DIR, decltype(&closedir)> dir(opendir(kBacklightClass), closedir);

    if (!dir) return "";

    while (struct dirent* entry = readdir(dir.get())) {
        if (entry->d_name[0] == '.') continue;
        return std::string(kBacklightClass) + "/" + entry->d_name;
    }
    return "";
}

#define LIGHT(t) {.id = static_cast<int>(t), .ordinal = 0, .type = t}

const std::vector<HwLight> kLights = {
        LIGHT(LightType::BACKLIGHT),
        LIGHT(LightType::BUTTONS),
        LIGHT(LightType::BATTERY),
        LIGHT(LightType::NOTIFICATIONS),
        LIGHT(LightType::ATTENTION),
};

}  // namespace

Lights::Lights() : mBacklightMax(255) {
    std::string value;
    int max;

    mBacklight = findBacklight();
    if (mBacklight.empty()) {
        LOG(WARNING) << "No backlight device";
    } else if (ReadFileToString(mBacklight + "/max_brightness", &value) &&
               ParseInt(Trim(value), &max) && max > 0) {
        mBacklightMax = max;
    }
    LOG(INFO) << "Backlight " << mBacklight << ", max brightness " << mBacklightMax;
}

ndk::ScopedAStatus Lights::setLightState(int id, const HwLightState& state) {
    switch (static_cast<LightType>(id)) {
        case LightType::BACKLIGHT:
            setBacklight(state);
            break;
        case LightType::BUTTONS:
            setButtons(state);
            break;
        case LightType::BATTERY: {
            std::lock_guard<std::mutex> lock(mLock);
            mBattery = state;
            updateIndicatorLocked();
            break;
        }
        case LightType::NOTIFICATIONS: {
            std::lock_guard<std::mutex> lock(mLock);
            mNotification = state;
            updateIndicatorLocked();
            break;
        }
        case LightType::ATTENTION: {
            std::lock_guard<std::mutex> lock(mLock);
            mAttention = state;
            // PowerManager turns the attention light off with an empty flash
            if (mAttention.flashOnMs == 0 && mAttention.flashOffMs == 0) {
                mAttention.color = 0;
            }
            updateIndicatorLocked();
            break;
        }
        default:
            return ndk::ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }
    return ndk::ScopedAStatus::ok();
}

ndk::ScopedAStatus Lights::getLights(std::vector<HwLight>* lights) {
    *lights = kLights;
    return ndk::ScopedAStatus::ok();
}

void Lights::setBacklight(const HwLightState& state) {
    if (mBacklight.empty()) return;

    writeInt(mBacklight + "/brightness",
             argbToBrightness(state.color) * mBacklightMax / 0xff);
}

// The key backlight only turns on and off
void Lights::setButtons(const HwLightState& state) {
    writeInt(kButtons, argbToBrightness(state.color) > 0 ? 1 : 0);
}

void Lights::updateIndicatorLocked() {
    if (isLit(mAttention)) {
        setIndicatorLocked(mAttention);
    } else if (isLit(mNotification)) {
        setIndicatorLocked(mNotification);
    } else {
        setIndicatorLocked(mBattery);
    }
}

void Lights::setIndicatorLocked(const HwLightState& state) {
    uint32_t color = state.color;
    uint32_t alpha = (color >> 24) & 0xff;
    bool blink = state.flashMode == FlashMode::TIMED && state.flashOnMs > 0 &&
                 state.flashOffMs > 0;
    int value[3] = {
            static_cast<int>((color >> 16) & 0xff),
            static_cast<int>((color >> 8) & 0xff),
            static_cast<int>(color & 0xff),
    };

    for (int i = 0; i < 3; i++) {
        if (alpha != 0xff && alpha != 0) value[i] = value[i] * alpha / 0xff;
        value[i] = value[i] * kWeight[i] / 100 * kIndicatorMax / 0xff;
    }

    for (int i = 0; i < 3; i++) {
        // Stop any blinking first: the timer trigger keeps its own brightness
        writeStr(ledPath(kIndicator[i], "trigger"), "none");
        writeInt(ledPath(kIndicator[i], "brightness"), value[i]);
    }

    if (!blink) return;

    for (int i = 0; i < 3; i++) {
        if (!value[i]) continue;
        writeStr(ledPath(kIndicator[i], "trigger"), "timer");
        writeIntWhenReady(ledPath(kIndicator[i], "delay_on"), state.flashOnMs);
        writeIntWhenReady(ledPath(kIndicator[i], "delay_off"), state.flashOffMs);
    }
}

}  // namespace light
}  // namespace hardware
}  // namespace android
}  // namespace aidl
