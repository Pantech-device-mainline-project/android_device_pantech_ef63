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

# Vendor security patch level
PRODUCT_PROPERTY_OVERRIDES += \
    ro.lineage.build.vendor_security_patch=2016-09-01

# Keylayout
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/keylayout/cr-tk-300k.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/cr-tk-300k.kl

# Camera: the sensor library of the rear IMX214 and the calibration library
# of its EEPROM
PRODUCT_PACKAGES += \
    libmmcamera_imx214 \
    libmmcamera_rumba_sa_eeprom

# Touch: high sensitivity and the pen mode, switched on in the display
# settings
PRODUCT_PACKAGES += \
    PenMode \
    vendor.lineage.touch@1.0-service.pantech
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)/PenMode

# Lights: the backlight, the key backlight of the touch keys and the RGB
# indicator
PRODUCT_PACKAGES += \
    android.hardware.lights-service.ef63

# NFC: the configuration of the PN547 of the vendor ROM
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/libnfc-nci.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-nci.conf \
    $(LOCAL_PATH)/configs/libnfc-nxp.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-nxp.conf

# Inherit from msm8974-common
$(call inherit-product, device/pantech/msm8974-common/msm8974.mk)
