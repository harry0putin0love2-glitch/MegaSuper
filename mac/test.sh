#!/bin/bash
# auval is the check Logic Pro does before it lists a plugin. Both chips are tested; Intel runs through Rosetta.
bad=0; [ "$(uname -m)" = arm64 ] && CHIPS="arm64 x86_64" || CHIPS=x86_64; cd "$(dirname "$0")/.."; mkdir -p results; clang++ -std=c++17 -ObjC++ -arch arm64 -arch x86_64 -mmacosx-version-min=11.0 -fno-objc-arc mac/try.mm -o try -framework Cocoa -framework OpenGL -framework AudioToolbox -framework AudioUnit -framework CoreAudio || exit 1
for q in out/*/Plugins/*; do codesign --verify --strict "$q" || { echo "FAIL signature $q"; bad=1; }; done; sleep 3; auval -a 2>/dev/null | grep -i "mega\|necr\|crypt"
for p in "$HOME"/Library/Audio/Plug-Ins/Components/*.component; do n=$(basename "$p" .component); P="$p/Contents/Info.plist"; g(){ /usr/libexec/PlistBuddy -c "Print :AudioComponents:0:$1" "$P"; }; t=$(g type); s=$(g subtype); m=$(g manufacturer)
  for a in $CHIPS; do perl -e 'alarm 400; exec @ARGV' arch -$a auval -strict -v "$t" "$s" "$m" > au.log 2>&1 && r=PASS || { r=FAIL; bad=1; }; echo "$r $a auval $n"; [ $r = FAIL ] && tail -45 au.log
    perl -e 'alarm 500; exec @ARGV' arch -$a ./try "$t" "$s" "$m" "results/$n $a.png" || { echo "FAIL $a open $n"; bad=1; }; done; done
[ $bad = 0 ] && echo "EVERYTHING PASSED"; exit $bad
