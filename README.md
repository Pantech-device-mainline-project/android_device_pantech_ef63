Copyright 2016, TekCafe Team

Device Tree For PANTECH SKY VEGA IRON 2
=======================================

Basic   | Spec Sheet
-------:|:-------------------------
CPU     | Quad-core 2.3 GHz Krait 400
CHIPSET | Qualcomm Snapdragon 801
GPU     | Adreno 330
Display | 5.3" Full HD Super AMOLED Display (1920 x 1080)
Memory  | 3GB RAM
Storage | 32GB
MicroSD | Up to 256 GB
Battery | 3,220 mAh
Dimensions | 144.2 x 73.5 x 7.9mm - 152g(Black), 153g(White)
Camera  | 13M wide OIS / 2.1M FULL HD


![SKY VEGA IRON 2](https://github.com/rlawoehd187/device_images/blob/main/Iron2.jpg?raw=true "SKY VEGA IRON2")

Mainline kernel (lineage-19.1-mainline)
---------------------------------------

This branch boots LineageOS 19.1 on the mainline Linux 7.4 kernel of
`kernel/pantech/msm8974`, with DRM/KMS (drm_hwcomposer), minigbm and Mesa
freedreno instead of the downstream display and GPU blobs. The common
setup of the mainline devices is in `device/pantech/msm8974-common`
(`TARGET_PANTECH_MAINLINE` keeps its downstream HALs out of the build).

Kernel build requirements:

- The clang 18 (`clang-r510928`) of the AOSP kernel prebuilts in
  `prebuilts/clang/kernel/aosp/linux-x86`.
- A host Rust toolchain (rustup stable) and bindgen: ashmem is the Rust
  driver. Override the paths with `MSM8974_RUST_TOOLCHAIN` and `MSM8974_BINDGEN`.
- Where the prebuilt clang 12 finds no host GCC, pass the host compilers with
  absolute paths, for example
  `export MSM8974_KERNEL_HOST_FLAGS="HOSTCC=$(command -v gcc) HOSTCXX=$(command -v g++)"`.

The stock aboot reads a QCDT `dt.img`; `dtbtool_ef63` packs the DTBs of the
S, K and L variants, each for every msm-id and board-id pair it lists.
