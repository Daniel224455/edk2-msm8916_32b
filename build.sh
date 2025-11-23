#!/bin/bash
# based on the instructions from edk2-platforms
rm -rf boot-j5nlte.img
set -e
. build_shim.sh
export PACKAGES_PATH=$PWD/edk2:$PWD/edk2-platforms:$PWD
export WORKSPACE=$PWD/workspace
. edk2/edksetup.sh

# not actually GCC5; it's GCC7 on Ubuntu 18.04.
# anyways, start the build
GCC5_ARM_PREFIX=arm-linux-gnueabi- build -s -n 0 -a ARM -t GCC5 -p Msm8916Pkg/Devices/j5nlte.dsc

# post-build packing
cat BootShim/BootShim.bin workspace/Build/Msm8916Pkg/DEBUG_GCC5/FV/MSM8916PKG_UEFI.fd > workspace/payload.bin
gzip -c < "workspace/payload.bin" > "boot-j5nlte.img"||exit 1
cat ImageResources/j5nlte.dtb >>boot-j5nlte.img||exit 1 
