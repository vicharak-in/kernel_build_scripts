# shellcheck shell=bash
# SPDX-License-Identifier: MIT
# Copyright (C) 2026 Suraj Sonawane
# Copyright (C) 2026 Vicharak Computers Pvt. Ltd.

# Makefile for qcs6490_axon_mini
# This file contains variables used for building qcs6490_axon_mini kernel
# To disable build options, comment the line or set it to false

# Device specific
DEVICE_NAME="qcs6490_axon_mini"
DEVICE_DTB_FILE="qcs6490-vicharak-axon-mini"
DEVICE_DEFCONFIG="qcs6490_axon_mini_defconfig"
DEVICE_CONFIG_FRAGMENT=
DEVICE_ARCH="arm64"
# CONFIG_EFI_ZBOOT=y: systemd-boot/U-Boot bootefi need the PE32+ vmlinuz.efi
DEVICE_KERNEL_IMAGE_FILE="${OUT_DIR}/arch/${DEVICE_ARCH}/boot/vmlinuz.efi"
DEVICE_DTB_DIR="${OUT_DIR}/arch/${DEVICE_ARCH}/boot/dts/qcom"
# Distro cross compiler (gcc-aarch64-linux-gnu) instead of a downloaded toolchain
DEVICE_CROSS_COMPILE="aarch64-linux-gnu-"

# Kernel release comes from CONFIG_LOCALVERSION ("-axon-mini"); an empty
# LOCALVERSION keeps setlocalversion from appending "+" on untagged trees so
# the package stays linux-image-<version>-axon-mini
export LOCALVERSION=

# Adds board DTB, *.dtbo.disabled overlays and the systemd-boot hook to the
# linux-image deb (see qcs6490_axon_mini/post_kerneldeb)
DEVICE_POST_KERNELDEB="qcs6490_axon_mini/post_kerneldeb"

# Build options
# To build kernel with performance configuration
PERF_BUILD=false
# To build kernel with clang
CLANG_BUILD=false
# Build modules along with kernel
MODULES_BUILD=true
# Build debian package
DEB_BUILD=true
# Pack kernel image using extlinux (board boots via systemd-boot, not extlinux)
PACK_KERNEL_BUILD=false
# Device specific clang version
DEVICE_CLANG_VERSION="17"
