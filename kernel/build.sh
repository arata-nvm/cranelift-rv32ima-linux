#!/bin/bash
set -euo pipefail
# usage: build.sh <kernel-version> <config-fragment> <output-dir>

version=$1
fragment=$2
out=$3
major=${version%%.*}
jobs=$(nproc)

cd /src
[[ -d "linux-${version}" ]] || curl -fL "https://cdn.kernel.org/pub/linux/kernel/v${major}.x/linux-${version}.tar.xz" | tar xJ
cd "linux-${version}"

export ARCH=riscv CROSS_COMPILE=riscv64-linux-gnu-
cp -p /kernel/rv32-nommu.dts arch/riscv/boot/dts/
make nommu_virt_defconfig
scripts/kconfig/merge_config.sh -m .config "${fragment}"
make olddefconfig

make -j"${jobs}" Image
cp arch/riscv/boot/Image "${out}/Image"
