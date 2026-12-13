#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
app="build/Mezclador de audio.app"
mkdir -p "$app/Contents/MacOS"
cp Info.plist "$app/Contents/"
ditto Resources "$app/Contents/Resources"
(cd Packages/AudioCore && swift build -c release)
b=Packages/AudioCore/.build/release
swiftc -O -whole-module-optimization -target "$(uname -m)-apple-macosx14.2" \
  -swift-version 5 -parse-as-library -I "$b/Modules" -I "$b/RTKernel.build" \
  "$b"/AudioCore.build/*.o "$b"/RTKernel.build/*.o App/*.swift App/UI/*.swift App/Debug/*.swift \
  -o "$app/Contents/MacOS/Audio Mixer"
codesign --force -s - --options runtime --entitlements App/Mixer.entitlements "$app"
codesign --verify --deep --strict "$app"
echo "$app"
