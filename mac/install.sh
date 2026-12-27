#!/bin/bash
# Copies the plugins and the sound library to your own Library folder. Needs no password and changes nothing else.
set -u; H="$(cd "$(dirname "$0")" && pwd)"; A="$HOME/Library/Audio/Plug-Ins"; L="$HOME/Library/Application Support/Megasynth"
mkdir -p "$A/Components" "$A/VST3" "$L"
for p in "$H"/Plugins/*.component; do n=$(basename "$p"); rm -rf "$A/Components/$n"; cp -R "$p" "$A/Components/" && xattr -dr com.apple.quarantine "$A/Components/$n" 2>/dev/null; done
for p in "$H"/Plugins/*.vst3; do n=$(basename "$p"); rm -rf "$A/VST3/$n"; cp -R "$p" "$A/VST3/" && xattr -dr com.apple.quarantine "$A/VST3/$n" 2>/dev/null; done
c=0; while IFS= read -r f; do n=$(basename "$f"); [ -f "$L/$n" ] && [ "$(stat -f %z "$L/$n")" = "$(stat -f %z "$f")" ] || { echo "Copying $n"; cp "$f" "$L/$n"; }; c=$((c+1)); done < <(find "$H" "$HOME/Downloads" -maxdepth 7 -name "Megasynth *.megalib" 2>/dev/null)
killall -9 AudioComponentRegistrar 2>/dev/null
k=$(ls "$L" | grep -c megalib$)
if [ "$k" -ge 5 ]; then echo "Done. Open Logic Pro. Megasynth is under Instrument > AU Instruments > Mega."; else echo "The plugins are installed, but $k of 5 sound library files were found. Unzip the big Windows ZIP in Downloads and run this again."; fi
