#!/bin/bash
# Builds Tele2Drive for this Mac (Apple Silicon or Intel).
set -e
cd "$(dirname "$0")"
command -v node >/dev/null || { echo "Install Node.js LTS from https://nodejs.org first."; exit 1; }
ARCH=$(node -p process.arch)
npm ci
node build/fetch-rclone-mac.js
npx electron-builder --mac dmg zip --$ARCH
echo "Done. Your .dmg is in the dist folder."
open dist
