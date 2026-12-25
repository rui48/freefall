#!/bin/bash
set -eu
cd "$(dirname "$0")"
(cd app && swift build --scratch-path .release-build -c release --product FreefallApp)
app="build/Freefall 中文版.app"
if [ -e "$app" ]; then echo "Output already exists: $app"; exit 1; fi
stock="/Applications/Freefall.app"
test "$(plutil -extract CFBundleShortVersionString raw "$stock/Contents/Info.plist")" = "0.3.1"
codesign --verify --deep --strict "$stock"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
ditto "$stock/Contents/Resources" "$app/Contents/Resources"
cp "$stock/Contents/PkgInfo" "$app/Contents/"
cp app/.release-build/release/FreefallApp "$app/Contents/MacOS/Freefall"
cp app/Resources/Freefall-Info.plist "$app/Contents/Info.plist"
plutil -replace CFBundleIdentifier -string local.freefall.zh "$app/Contents/Info.plist"
plutil -replace CFBundleDisplayName -string 'Freefall 中文版' "$app/Contents/Info.plist"
plutil -replace CFBundleName -string 'Freefall 中文版' "$app/Contents/Info.plist"
cp LICENSE "$app/Contents/Resources/LICENSE.txt"
codesign --force --options runtime --entitlements app/Resources/Freefall.entitlements --sign - "$app"
codesign --verify --deep --strict --verbose=1 "$app"
