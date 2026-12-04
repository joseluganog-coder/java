
#!/usr/bin/env bash
set -euo pipefail

root="$PWD"

git clone --depth 1 --branch devel https://github.com/TASEmulators/freej2me-plus.git upstream

cd upstream

# Corrigir versões antigas do Java nos arquivos XML
find . -name '*.xml' -type f -exec sed -i -E \
's/(1\.5|1\.6|1\.7)/1.8/g' {} +

# Forçar Java 8 no Ant
ant -Dant.build.javac.source=8 \
    -Dant.build.javac.target=8 \
    -Djavac.source=8 \
    -Djavac.target=8

make -C src/libretro -j2 platform=unix \
    CC=arm-linux-gnueabihf-gcc \
    CXX=arm-linux-gnueabihf-g++

core=$(find src/libretro -name '*libretro.so' -print -quit)
test -n "$core"

arm-linux-gnueabihf-readelf -h "$core" | grep -E 'Machine:.*ARM'
arm-linux-gnueabihf-readelf -A "$core" | grep 'Tag_ABI_VFP_args: VFP registers'

dest="$root/out/ROOTFS/opt/deepjava2"
mkdir -p "$dest"

cp "$core" "$dest/core.so"
cp build/freej2me_plus-lr.jar "$dest/"
cp build/freej2me_plus.jar "$dest/"
cp "$root/overlay/launch.sh" "$dest/"

chmod +x "$dest/launch.sh"

cp LICENSE "$dest/LICENSE"

git rev-parse HEAD > "$dest/upstream-commit.txt"

git archive --format=tar.gz -o "$root/out/upstream-source.tar.gz" HEAD

cp "$root/README.md" "$root/out/"

(cd "$dest" && sha256sum core.so *.jar launch.sh > SHA256SUMS)
