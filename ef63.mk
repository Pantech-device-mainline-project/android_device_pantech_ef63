#
# Copyright (C) 2014 The CyanogenMod Project
#           (C) 2017-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
# Pantech VEGA IRON 2 (EF63) on the mainline kernel: product configuration.
#

LOCAL_PATH := device/pantech/ef63

$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)
$(call inherit-product, frameworks/native/build/phone-xhdpi-2048-dalvik-heap.mk)

# Boot animation
TARGET_SCREEN_HEIGHT := 1920
TARGET_SCREEN_WIDTH := 1080

# Debugfs: the legacy QCOM sepolicy still reads debugfs, which the
# restrictions neverallow
PRODUCT_SET_DEBUGFS_RESTRICTIONS := false

# Permissions
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.accessory.xml \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth_le.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.wifi.direct.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.direct.xml \
    frameworks/native/data/etc/android.hardware.wifi.passpoint.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.passpoint.xml

# APEX
OVERRIDE_TARGET_FLATTEN_APEX := true
OVERRIDE_PRODUCT_COMPRESSED_APEX := false

# Features the device cannot back yet
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/ef63-unavailable-features.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/ef63-unavailable-features.xml

# Audio: no sound card on the mainline kernel yet; the stub primary HAL of
# AOSP takes the place of one so that audioserver and the framework come up
PRODUCT_PACKAGES += \
    android.hardware.audio@7.0-impl \
    android.hardware.audio.effect@7.0-impl \
    android.hardware.audio.service \
    audio.primary.default \
    audio.r_submix.default

PRODUCT_COPY_FILES += \
    frameworks/av/media/libeffects/data/audio_effects.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_effects.xml \
    frameworks/av/services/audiopolicy/config/audio_policy_configuration_generic.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration.xml \
    frameworks/av/services/audiopolicy/config/primary_audio_policy_configuration_7_0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/primary_audio_policy_configuration.xml \
    frameworks/av/services/audiopolicy/config/r_submix_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/r_submix_audio_policy_configuration.xml \
    frameworks/av/services/audiopolicy/config/audio_policy_volumes.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_volumes.xml \
    frameworks/av/services/audiopolicy/config/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/etc/default_volume_tables.xml \
    frameworks/av/services/audiopolicy/config/surround_sound_configuration_5_0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/surround_sound_configuration_5_0.xml

# Bluetooth: the AOSP Linux HAL drives the WCN3680 through the btqcomsmd
# hci0, whose public address bdaddr sets from the serial number
PRODUCT_PACKAGES += \
    android.hardware.bluetooth@1.1-service.btlinux \
    bdaddr

# Display (mainline: DRM/KMS through drm_hwcomposer, buffers from minigbm,
# GPU through Mesa freedreno)
PRODUCT_PACKAGES += \
    android.hardware.graphics.composer@2.4-service \
    hwcomposer.drm \
    android.hardware.graphics.allocator@4.0-service.minigbm_msm \
    android.hardware.graphics.mapper@4.0-impl.minigbm_msm \
    gralloc.minigbm_msm \
    mesa3d \
    android.frameworks.displayservice@1.0.vendor

# Firmware: the A330 microcode the msm DRM driver loads
PRODUCT_COPY_FILES += \
    vendor/pantech/msm8974-common/proprietary/vendor/etc/firmware/a330_pfp.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/qcom/a330_pfp.fw \
    vendor/pantech/msm8974-common/proprietary/vendor/etc/firmware/a330_pm4.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/qcom/a330_pm4.fw

# Gatekeeper
PRODUCT_PACKAGES += \
    android.hardware.gatekeeper@1.0-service.software

# Health
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-impl.recovery \
    android.hardware.health@2.1-service

# HIDL
PRODUCT_PACKAGES += \
    android.hidl.base@1.0 \
    android.hidl.base@1.0.vendor \
    android.hidl.manager@1.0 \
    libhidltransport \
    libhidltransport.vendor \
    libhwbinder \
    libhwbinder.vendor

# Init
PRODUCT_PACKAGES += \
    init.ef63.wlan_mac.sh \
    init.qcom.rc \
    init.qcom.usb.rc \
    init.recovery.qcom.rc \
    ueventd.qcom.rc \
    fstab.qcom \
    fstab.qcom_ramdisk

# Keylayout
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/keylayout/cr-tk-300k.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/cr-tk-300k.kl \
    $(LOCAL_PATH)/keylayout/gpio-keys.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/gpio-keys.kl

# KeyMint (software, mainline has no QSEECom)
PRODUCT_PACKAGES += \
    android.hardware.security.keymint-service

# Lights: the backlight, the key backlight of the touch keys and the RGB
# indicator
PRODUCT_PACKAGES += \
    android.hardware.lights-service.ef63

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay

# Resolution
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# USB
PRODUCT_PACKAGES += \
    android.hardware.usb@1.0-service.basic

# Vibrator: the one of the PM8941, as a force feedback input device
PRODUCT_PACKAGES += \
    android.hardware.vibrator-service.ef63

# Wi-Fi: wcn36xx over nl80211, with the default Wi-Fi HAL and a vendor HAL
# of our own through which the framework sets the country code
PRODUCT_PACKAGES += \
    android.hardware.wifi@1.0-service \
    hostapd \
    libwpa_client \
    wifi_vendor_hal_ef63.xml \
    wificond \
    wpa_supplicant

# The driver commands of wpa_supplicant (BOARD_WPA_SUPPLICANT_PRIVATE_LIB),
# built with CFI as wpa_supplicant is, which calls into them
PRODUCT_CFI_INCLUDE_PATHS += \
    device/pantech/ef63/wifi/wpa_supplicant_8_lib

# The calibration of the WCN3680 of the vendor tree, which wcn36xx loads
# from the firmware path
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/wifi/p2p_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/p2p_supplicant_overlay.conf \
    $(LOCAL_PATH)/wifi/wpa_supplicant.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant.conf \
    $(LOCAL_PATH)/wifi/wpa_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant_overlay.conf \
    $(LOCAL_PATH)/wifi/WCNSS_qcom_wlan_nv.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/wlan/prima/WCNSS_qcom_wlan_nv.bin

# Vendor properties
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.egl=mesa \
    ro.hardware.gralloc=minigbm_msm \
    ro.hardware.hwcomposer=drm \
    ro.opengles.version=196608 \
    debug.sf.latch_unsignaled=1 \
    ro.sf.disable_triple_buffer=1
