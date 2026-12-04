#!/bin/sh
mkdir -p /roms/java
exec > /roms/java/deepjava2-log.txt 2>&1
set -eu
BASE=/opt/deepjava2
OLD="$HOME/.deepos-java-v01"
if [ ! -x "$OLD/bin/java" ]; then
 mkdir -p "$OLD"
 tar -xzf /opt/deepos-java/runtime.tar.gz -C "$OLD"
fi
export PATH="$OLD/bin:$PATH"
java -version
mkdir -p /roms/bios/deepjava2 /roms/saves/DeepJava2
cp "$BASE/freej2me_plus-lr.jar" /roms/bios/deepjava2/
# Both path conventions, including old cores that concatenate without slash.
cp "$BASE/freej2me_plus-lr.jar" /roms/bios/deepjava2freej2me_plus-lr.jar
CFG="$HOME/.deepjava2.cfg"
printf 'system_directory = "/roms/bios/deepjava2/"\nsavefile_directory = "/roms/saves/DeepJava2"\nsavestate_directory = "/roms/saves/DeepJava2"\n' > "$CFG"
echo "ROM: $1"
exec ga36-retroarch --verbose --appendconfig "$CFG" -L "$BASE/core.so" "$1"
