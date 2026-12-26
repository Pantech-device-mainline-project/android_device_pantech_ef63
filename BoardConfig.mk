#
# Copyright (C) 2016 The CyanogenMod Project
#           (C) 2017-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
# Pantech VEGA IRON 2 (EF63) on the mainline kernel: board configuration.
#

DEVICE_PATH := device/pantech/ef63

include device/pantech/msm8974-common/BoardConfigCommon.mk

# Init
TARGET_INIT_VENDOR_LIB := libinit_ef63
TARGET_RECOVERY_DEVICE_MODULES := libinit_ef63

# Kernel: the aboot reads a QCDT dt.img of the EF63 DTB alone
TARGET_CUSTOM_DTBTOOL := dtbtool_ef63
TARGET_KERNEL_CONFIG := \
    qcom_defconfig \
    pantech-msm8974.config \
    ef63.config

# OTA
TARGET_OTA_ASSERT_DEVICE := ef63l,ef63s,ef63k,ef63

# Partitions
BOARD_USERDATAIMAGE_PARTITION_SIZE := 26534215680

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Releasetools: put the video firmware of the variant in place on install
TARGET_RELEASETOOLS_EXTENSIONS := $(DEVICE_PATH)/releasetools
