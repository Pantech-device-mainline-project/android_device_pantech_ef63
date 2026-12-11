#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),ef63)

include $(call all-makefiles-under,$(LOCAL_PATH))

# The mount point of the modem partition, which holds the firmware of the
# remote processors
FIRMWARE_MOUNT_POINT := $(TARGET_OUT_VENDOR)/firmware_mnt
$(FIRMWARE_MOUNT_POINT):
	@echo "Creating $(FIRMWARE_MOUNT_POINT)"
	@mkdir -p $(FIRMWARE_MOUNT_POINT)

ALL_DEFAULT_INSTALLED_MODULES += $(FIRMWARE_MOUNT_POINT)

# Its images, under the kernel firmware search path (firmware-name "image/...")
FIRMWARE_IMAGE_SYMLINK := $(TARGET_OUT_VENDOR)/firmware/image
$(FIRMWARE_IMAGE_SYMLINK):
	@echo "Firmware image link: $@"
	@mkdir -p $(dir $@)
	@rm -rf $@
	$(hide) ln -sf /vendor/firmware_mnt/image $@

ALL_DEFAULT_INSTALLED_MODULES += $(FIRMWARE_IMAGE_SYMLINK)

endif
