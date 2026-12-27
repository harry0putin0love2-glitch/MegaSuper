#!/bin/bash
# Builds every plugin as Audio Unit (Logic, GarageBand) and VST3, for Apple chips and Intel in one file.
set -euo pipefail; cd "$(dirname "$0")/.."; ROOT=$PWD; J=$(sysctl -n hw.ncpu); export MACOSX_DEPLOYMENT_TARGET=11.0
one(){ # folder, extra make words
  local d=$1; shift
  for a in arm64 x86_64; do
    local X=""; [ $a = x86_64 ] && X="-march=x86-64-v2"
    make -C "$ROOT/dpf" clean >/dev/null 2>&1 || true
    local O="$d/build/obj-mac-$a"; local P="pre/$a/$d"; for w in "$@"; do case "$w" in FX=*) O="$O/${w#FX=}"; P="$P/${w#FX=}";; esac; done; rm -rf "$O"; mkdir -p "$O"; cp -R "$P/" "$O/"; find "$O" -name "*.o" -exec touch {} +
    ( cd "$d"; make T=mac-$a CC="clang -arch $a" CXX="clang++ -arch $a" CFLAGS="-mmacosx-version-min=11.0" CXXFLAGS="-mmacosx-version-min=11.0" LDFLAGS="-mmacosx-version-min=11.0" ARCHFLAGS="$X" TARGETS="au vst3" -j$J "$@" )
  done; }
one mega
one soul
for f in $(ls fx/gen); do one fx FX=$f; done
OUT="$ROOT/out/MegaSuper for Mac"; rm -rf "$ROOT/out"; mkdir -p "$OUT/Plugins"
ME=$(uname -m); [ $ME = arm64 ] && OT=x86_64 || OT=arm64 # the bundle from this Mac's own chip is complete; the other one lends its half
for d in mega soul fx; do A="$d/build/bin-mac-$ME"; B="$d/build/bin-mac-$OT"
  find "$A" -maxdepth 1 \( -name "*.component" -o -name "*.vst3" \) | while read -r b; do n=$(basename "$b"); cp -R "$b" "$OUT/Plugins/$n"; find "$b/Contents/MacOS" -type f | while read -r m; do r=${m#"$A/"}; lipo -create "$m" "$B/$r" -output "$OUT/Plugins/$r"; strip -x "$OUT/Plugins/$r" || true; done; codesign --force --deep -s - "$OUT/Plugins/$n"; done; done
cp mac/install.sh "$OUT/install.sh"; cp "mac/READ ME.txt" "$OUT/"; for f in "$OUT"/Plugins/*/Contents/MacOS/*; do lipo -info "$f"; done; cat "$OUT/Plugins/Megasynth.component/Contents/Info.plist"; ls -R "$OUT" | head -80
