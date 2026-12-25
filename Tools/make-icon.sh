#!/bin/zsh
# Compiles Resources/AppIcon.icon into Resources/Assets.car, Resources/AppIcon.icns and docs/icon.png.
# Only needed after changing the icon (open AppIcon.icon in Icon Composer). Requires Xcode 26 or later.
set -euo pipefail
cd "${0:A:h}/.."

out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
xcrun actool Resources/AppIcon.icon --compile "$out" --app-icon AppIcon --platform macosx \
    --minimum-deployment-target 14.0 --output-partial-info-plist "$out/partial.plist" > /dev/null
cp "$out/Assets.car" "$out/AppIcon.icns" Resources/

"$(xcode-select -p)/../Applications/Icon Composer.app/Contents/Executables/ictool" Resources/AppIcon.icon \
    --export-image --output-file docs/icon.png --platform macOS --rendition Default --width 256 --height 256 --scale 1
