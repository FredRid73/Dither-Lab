#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
if ! xcode-select -p >/dev/null 2>&1; then xcode-select --install; echo 'Relancez après installation des outils.'; exit 1; fi
APP="$PWD/Build/Dither Lab.app"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
swiftc -O -framework Cocoa -framework WebKit Sources/main.swift -o "$APP/Contents/MacOS/DitherLab"
cp Sources/AppIcon.icns Sources/index.html LICENSE.md "$APP/Contents/Resources/"
cat > "$APP/Contents/Info.plist" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?><!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd"><plist version="1.0"><dict><key>CFBundleIconFile</key><string>AppIcon</string><key>CFBundleExecutable</key><string>DitherLab</string><key>CFBundleIdentifier</key><string>local.ditherlab.app</string><key>CFBundleName</key><string>Dither Lab</string><key>CFBundlePackageType</key><string>APPL</string><key>CFBundleShortVersionString</key><string>2.2.3</string><key>CFBundleVersion</key><string>2026</string><key>NSHumanReadableCopyright</key><string>© 2026 FredRid</string><key>NSHighResolutionCapable</key><true/></dict></plist>
EOF
codesign --force --sign - "$APP"
echo "Application créée : $APP"
open "$APP"
