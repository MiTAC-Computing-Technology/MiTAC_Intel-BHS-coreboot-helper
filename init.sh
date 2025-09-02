#!/bin/bash

WORK_DIR=$(pwd)
COREBOOT_DIR=${WORK_DIR}/coreboot
COREBOOT_REPO_URL="https://github.com/coreboot/coreboot"
BIN_DIR=${WORK_DIR}/bins
PATCH_DIR=${WORK_DIR}/patches
MITAC_PLATFORM=${1}

echo "=== Setup Start For $MITAC_PLATFORM==="
if [ "$MITAC_PLATFORM" != "sc513g6" ] && [ "$MITAC_PLATFORM" != "r520g6sb" ]; then
    echo "Wrong platform, only supports 'sc513g6' and 'r520g6sb'"
    exit
fi

#
# Clone Source Code
#
echo "Clone coreboot"
if [ -d $COREBOOT_DIR ]; then
    rm -rf $COREBOOT_DIR
fi
git clone $COREBOOT_REPO_URL

#
# Apply Patches
#
echo "Patch coreboot"
cd $COREBOOT_DIR
if [ -n "$(ls -A "$PATCH_DIR")" ]; then
    git am $PATCH_DIR/*.patch --whitespace=fix
fi

#
# Build Compiler Toolchain
#
echo "Build Compiler Toolchain"
cd $COREBOOT_DIR
make crossgcc-i386 CPUS=$(nproc)

#
# Copy Binaries
#
echo "Copy Binaries to site-local/$MITAC_PLATFORM"
cd $COREBOOT_DIR
mkdir -p site-local/$MITAC_PLATFORM
cp $BIN_DIR/* site-local/$MITAC_PLATFORM

#
# Configure MiTAC platform
#
echo "Configure for $MITAC_PLATFORM"
cd $COREBOOT_DIR
if [ "$MITAC_PLATFORM" = "sc513g6" ]; then
    make defconfig KBUILD_DEFCONFIG="configs/builder/config.mitaccomputing.sc513g6"
elif [ "$MITAC_PLATFORM" = "r520g6sb" ]; then
    make defconfig KBUILD_DEFCONFIG="configs/builder/config.mitaccomputing.r520g6sb"
fi

echo "=== Setup Finished ==="
