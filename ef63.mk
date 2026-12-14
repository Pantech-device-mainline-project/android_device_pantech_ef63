#
# Copyright (C) 2014 The CyanogenMod Project
#           (C) 2017-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
# Pantech VEGA IRON 2 (EF63) on the mainline kernel: product configuration.
#

LOCAL_PATH := device/pantech/ef63

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay

# Variant firmware
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/releasetools/device_check.sh:install/bin/device_check.sh

# Keylayout
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/keylayout/cr-tk-300k.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/cr-tk-300k.kl

# Lights: the backlight, the key backlight of the touch keys and the RGB
# indicator
PRODUCT_PACKAGES += \
    android.hardware.lights-service.ef63

# Inherit from msm8974-common
$(call inherit-product, device/pantech/msm8974-common/msm8974.mk)
