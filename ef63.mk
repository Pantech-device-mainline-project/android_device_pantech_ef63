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

# Camera: the msm8974-common camera HAL (HAL3, in the vendor camera provider)
# and the hammerhead mm-camera daemon with the Pantech sensor libraries,
# over the camera_v2 port of the kernel
PRODUCT_PACKAGES += \
    android.hardware.camera.provider@2.4-impl \
    android.hardware.camera.provider@2.4-service \
    camera.device@3.2-impl \
    camera.msm8974 \
    libmmcamera_interface \
    libmmjpeg_interface \
    libqomx_core \
    libmmcamera_imx214 \
    libmmcamera_s5k6b2yx \
    libmmcamera_rumba_sa_eeprom \
    libshim_af_tune \
    libshim_isp_dual \
    libshim_faceproc \
    libstdc++.vendor

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.camera.flash-autofocus.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.flash-autofocus.xml \
    frameworks/native/data/etc/android.hardware.camera.front.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.front.xml \
    device/pantech/msm8974-common/configs/media_profiles_V1_0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_V1_0.xml

# The blobs of the camera daemon (msm8974-common proprietary-files-qc.txt
# and the chromatix of proprietary-files.txt). C2D runs on KGSL, which the
# mainline kernel does not have; the ef71 ships the same set.
PRODUCT_COPY_FILES += \
    vendor/pantech/msm8974-common/proprietary/vendor/bin/mm-qcamera-daemon:$(TARGET_COPY_OUT_VENDOR)/bin/mm-qcamera-daemon \
    vendor/pantech/msm8974-common/proprietary/vendor/firmware/cpp_firmware_v1_1_1.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/cpp_firmware_v1_1_1.fw \
    vendor/pantech/msm8974-common/proprietary/vendor/firmware/cpp_firmware_v1_1_6.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/cpp_firmware_v1_1_6.fw \
    vendor/pantech/msm8974-common/proprietary/vendor/firmware/cpp_firmware_v1_2_0.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/cpp_firmware_v1_2_0.fw \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libC2D2.so:$(TARGET_COPY_OUT_VENDOR)/lib/libC2D2.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libadreno_utils.so:$(TARGET_COPY_OUT_VENDOR)/lib/libadreno_utils.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libc2d30-a3xx.so:$(TARGET_COPY_OUT_VENDOR)/lib/libc2d30-a3xx.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAA_ST_gc0339_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAA_ST_gc0339_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAA_ST_gc0339_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAA_ST_gc0339_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAA_ST_gc0339_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAA_ST_gc0339_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAB_ST_s5k4e1_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAB_ST_s5k4e1_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAB_ST_s5k4e1_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAB_ST_s5k4e1_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAB_ST_s5k4e1_hfr_120fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAB_ST_s5k4e1_hfr_120fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAB_ST_s5k4e1_hfr_60fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAB_ST_s5k4e1_hfr_60fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAB_ST_s5k4e1_hfr_90fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAB_ST_s5k4e1_hfr_90fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAB_ST_s5k4e1_liveshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAB_ST_s5k4e1_liveshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAB_ST_s5k4e1_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAB_ST_s5k4e1_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAB_ST_s5k4e1_snapshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAB_ST_s5k4e1_snapshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAB_ST_s5k4e1_video_hd.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAB_ST_s5k4e1_video_hd.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_SKUAB_ST_s5k4e1_zsl.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_SKUAB_ST_s5k4e1_zsl.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx134_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx134_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx134_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx134_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx134_hfr_120.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx134_hfr_120.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx134_hfr_60.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx134_hfr_60.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx134_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx134_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx134_snapshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx134_snapshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx135_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx135_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx135_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx135_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx135_hfr_120.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx135_hfr_120.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx135_hfr_60.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx135_hfr_60.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx135_hfr_90.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx135_hfr_90.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx135_liveshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx135_liveshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx135_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx135_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx135_snapshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx135_snapshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx135_video_hd.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx135_video_hd.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx214_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx214_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx214_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx214_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx214_hfr_120.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx214_hfr_120.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx214_hfr_60.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx214_hfr_60.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx214_liveshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx214_liveshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx214_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx214_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx214_snapshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx214_snapshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx214_video_hd.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx214_video_hd.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx214_video_uhd.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx214_video_uhd.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_imx214_zsl.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_imx214_zsl.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov2720_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov2720_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov2720_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov2720_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov2720_hfr.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov2720_hfr.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov2720_liveshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov2720_liveshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov2720_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov2720_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov2720_zsl.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov2720_zsl.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov5648_oty5f03_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov5648_oty5f03_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov5648_oty5f03_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov5648_oty5f03_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov5648_oty5f03_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov5648_oty5f03_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov5648_oty5f03_snapshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov5648_oty5f03_snapshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov5648_oty5f03_zsl.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov5648_oty5f03_zsl.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_hfr_120fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_hfr_120fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_hfr_60fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_hfr_60fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_hfr_90fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_hfr_90fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_liveshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_liveshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_liveshot_hd.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_liveshot_hd.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_preview_hd.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_preview_hd.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_snapshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_snapshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_snapshot_hd.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_snapshot_hd.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_video_hd.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_video_hd.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8825_zsl.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8825_zsl.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8865_q8v18a_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8865_q8v18a_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8865_q8v18a_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8865_q8v18a_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8865_q8v18a_hfr_120fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8865_q8v18a_hfr_120fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8865_q8v18a_hfr_60fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8865_q8v18a_hfr_60fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8865_q8v18a_hfr_90fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8865_q8v18a_hfr_90fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8865_q8v18a_liveshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8865_q8v18a_liveshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8865_q8v18a_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8865_q8v18a_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8865_q8v18a_snapshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8865_q8v18a_snapshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8865_q8v18a_video_hd.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8865_q8v18a_video_hd.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov8865_q8v18a_zsl.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov8865_q8v18a_zsl.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov9724_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov9724_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov9724_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov9724_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov9724_liveshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov9724_liveshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_ov9724_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_ov9724_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k3l1yx_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k3l1yx_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k3l1yx_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k3l1yx_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k3l1yx_hfr_120fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k3l1yx_hfr_120fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k3l1yx_hfr_60fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k3l1yx_hfr_60fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k3l1yx_hfr_90fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k3l1yx_hfr_90fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k3l1yx_liveshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k3l1yx_liveshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k3l1yx_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k3l1yx_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k3l1yx_snapshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k3l1yx_snapshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k3l1yx_video_hd.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k3l1yx_video_hd.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k3l1yx_zsl.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k3l1yx_zsl.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k6b2yx_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k6b2yx_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k6b2yx_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k6b2yx_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k6b2yx_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k6b2yx_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k6b2yx_vt.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k6b2yx_vt.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_s5k6b2yx_vt_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_s5k6b2yx_vt_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuab_shinetech_gc0339_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuab_shinetech_gc0339_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuab_shinetech_gc0339_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuab_shinetech_gc0339_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuab_shinetech_gc0339_liveshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuab_shinetech_gc0339_liveshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuab_shinetech_gc0339_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuab_shinetech_gc0339_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuab_shinetech_gc0339_snapshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuab_shinetech_gc0339_snapshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuab_shinetech_gc0339_zsl.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuab_shinetech_gc0339_zsl.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov12830_p12v01c_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov12830_p12v01c_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov12830_p12v01c_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov12830_p12v01c_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov12830_p12v01c_hfr_120fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov12830_p12v01c_hfr_120fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov12830_p12v01c_hfr_60fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov12830_p12v01c_hfr_60fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov12830_p12v01c_hfr_90fps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov12830_p12v01c_hfr_90fps.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov12830_p12v01c_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov12830_p12v01c_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov12830_p12v01c_snapshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov12830_p12v01c_snapshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov12830_p12v01c_video_hd.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov12830_p12v01c_video_hd.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov12830_p12v01c_zsl.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov12830_p12v01c_zsl.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov5648_p5v23c_common.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov5648_p5v23c_common.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov5648_p5v23c_default_video.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov5648_p5v23c_default_video.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov5648_p5v23c_preview.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov5648_p5v23c_preview.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libchromatix_skuf_ov5648_p5v23c_snapshot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libchromatix_skuf_ov5648_p5v23c_snapshot.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libgsl.so:$(TARGET_COPY_OUT_VENDOR)/lib/libgsl.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera2_c2d_module.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera2_c2d_module.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera2_cpp_module.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera2_cpp_module.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera2_iface_modules.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera2_iface_modules.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera2_imglib_modules.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera2_imglib_modules.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera2_isp_modules.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera2_isp_modules.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera2_pproc_modules.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera2_pproc_modules.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera2_sensor_modules.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera2_sensor_modules.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera2_stats_algorithm.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera2_stats_algorithm.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera2_stats_modules.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera2_stats_modules.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera2_vpe_module.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera2_vpe_module.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera2_wnr_module.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera2_wnr_module.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera_faceproc.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera_faceproc.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera_hdr_lib.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera_hdr_lib.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera_image_stab.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera_image_stab.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera_imglib.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera_imglib.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmcamera_wavelet_lib.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmcamera_wavelet_lib.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmjpeg.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmjpeg.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libmmqjpeg_codec.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmmqjpeg_codec.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/liboemcamera.so:$(TARGET_COPY_OUT_VENDOR)/lib/liboemcamera.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libqmi_encdec.so:$(TARGET_COPY_OUT_VENDOR)/lib/libqmi_encdec.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libqomx_jpegenc.so:$(TARGET_COPY_OUT_VENDOR)/lib/libqomx_jpegenc.so \
    vendor/pantech/msm8974-common/proprietary/vendor/lib/libsensor1.so:$(TARGET_COPY_OUT_VENDOR)/lib/libsensor1.so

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

# Codec2: the DMA-BUF heaps, not the /dev/ion of the camera compat layer
PRODUCT_PROPERTY_OVERRIDES += \
    debug.c2.use_dmabufheaps=1
