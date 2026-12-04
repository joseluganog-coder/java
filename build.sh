#!/usr/bin/env bash
set -euo pipefail
root="$PWD"
python3 -m zipfile -e source.zip "$root"
cd source
ant -Dsource.version=8 -Dtarget.version=8
make -C src/libretro -j2 platform=unix CC=arm-linux-gnueabihf-gcc CXX=arm-linux-gnueabihf-g++
core=$(find src/libretro -name '*libretro.so' -print -quit)
test -n "$core"
arm-linux-gnueabihf-readelf -h "$core" | grep -E 'Machine:.*ARM'
arm-linux-gnueabihf-readelf -A "$core" | grep 'Tag_ABI_VFP_args: VFP registers'
dest="$root/out/ROOTFS/opt/deepjava2"
mkdir -p "$dest"
cp "$core" "$dest/core.so"
cp build/freej2me_plus-lr.jar build/freej2me_plus.jar LICENSE "$dest/"
cp "$root/overlay/launch.sh" "$dest/"
chmod +x "$dest/launch.sh"
(cd "$dest" && sha256sum core.so *.jar launch.sh > SHA256SUMS)
cp "$root/README.md" "$root/out/"
tar --exclude=build --exclude='*.o' --exclude='*.so' -czf "$root/out/upstream-source.tar.gz" .
