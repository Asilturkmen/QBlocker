#!/bin/zsh
# Builds QBlocker, signs it, installs it to /Applications and starts it.
# Build only: Tools/install.sh --build-only  →  build/QBlocker.app
set -euo pipefail
cd "${0:A:h}/.."

app=build/QBlocker.app
rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
swiftc -O -swift-version 6 -parse-as-library Sources/*.swift -o "$app/Contents/MacOS/QBlocker"
cp Resources/Info.plist "$app/Contents/"
cp -R Resources/AppIcon.icns Resources/Assets.car Resources/*.lproj "$app/Contents/Resources/"

# With a developer certificate macOS treats every build as the same app, so permissions survive
# updates. Without one, a local (ad hoc) signature is enough to run it.
identity=$(security find-identity -v -p codesigning | awk '/Apple Development/ && !found { print $2; found = 1 }')
codesign --force --sign "${identity:--}" "$app"

[[ "${1:-}" == "--build-only" ]] && exit 0

pkill -x QBlocker && sleep 1 || true
rm -rf /Applications/QBlocker.app
mv "$app" /Applications/ # Move, don't copy: Spotlight would list both.
open /Applications/QBlocker.app
echo "Installed: /Applications/QBlocker.app"
