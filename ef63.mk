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
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.accessory.xml

# APEX
OVERRIDE_TARGET_FLATTEN_APEX := true
OVERRIDE_PRODUCT_COMPRESSED_APEX := false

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
    init.qcom.rc \
    init.qcom.usb.rc \
    init.recovery.qcom.rc \
    ueventd.qcom.rc \
    fstab.qcom \
    fstab.qcom_ramdisk

# Keylayout
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/keylayout/gpio-keys.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/gpio-keys.kl

# KeyMint (software, mainline has no QSEECom)
PRODUCT_PACKAGES += \
    android.hardware.security.keymint-service

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay

# Resolution
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# USB
PRODUCT_PACKAGES += \
    android.hardware.usb@1.0-service.basic

# Vendor properties
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.egl=mesa \
    ro.hardware.gralloc=minigbm_msm \
    ro.hardware.hwcomposer=drm \
    ro.opengles.version=196608 \
    debug.sf.latch_unsignaled=1 \
    ro.sf.disable_triple_buffer=1
