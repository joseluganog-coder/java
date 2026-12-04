#!/bin/sh
set -eu
mkdir -p /roms/java
exec > /roms/java/deepjava2-log.txt 2>&1
BASE=/opt/deepjava2
OLD="$HOME/.deepos-java-v01"
if [ ! -x "$OLD/bin/java" ]; then
 mkdir -p "$OLD"
 tar -xzf /opt/deepos-java/runtime.tar.gz -C "$OLD"
fi
SYS="$HOME/.deepjava21-system"
RUNTIME="$SYS/freej2me_plus_runtime/linux-arm/bin"
mkdir -p "$RUNTIME" /roms/saves/DeepJava2
export DEEPJAVA_REAL_JAVA="$OLD/bin/java"
export DEEPJAVA_ERROR=/roms/java/deepjava2-java-error.txt
: > "$DEEPJAVA_ERROR"
cat > "$RUNTIME/java" <<'WRAP'
#!/bin/sh
exec 2>>"$DEEPJAVA_ERROR"
printf 'Java invocation: %s\n' "$*" >&2
exec "$DEEPJAVA_REAL_JAVA" "$@"
WRAP
chmod 700 "$RUNTIME/java"
cp "$BASE/freej2me_plus-lr.jar" "$RUNTIME/"
cp "$BASE/freej2me_plus-lr.jar" "$SYS/"
export PATH="$RUNTIME:$OLD/bin:$PATH"
echo 'DeepJava 2.1'
"$OLD/bin/java" -version
if command -v ldd >/dev/null; then ldd "$OLD/jre/bin/java" || true; fi
CFG="$HOME/.deepjava2.cfg"
printf 'system_directory = "%s"\nsavefile_directory = "/roms/saves/DeepJava2"\nsavestate_directory = "/roms/saves/DeepJava2"\n' "$SYS" > "$CFG"
echo "ROM: $1"
rc=0
ga36-retroarch --verbose --appendconfig "$CFG" -L "$BASE/core.so" "$1" || rc=$?
if [ -f "$SYS/freej2me_system/FreeJ2ME.log" ]; then cp "$SYS/freej2me_system/FreeJ2ME.log" /roms/java/deepjava2-engine.log; fi
echo "RetroArch exit: $rc"
exit "$rc"
