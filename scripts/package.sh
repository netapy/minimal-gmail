#!/usr/bin/env bash
# Build the Chrome Web Store upload zip from the manifest version.
set -euo pipefail
cd "$(dirname "$0")/.."
VERSION=$(node -p "require('./manifest.json').version")
OUT="focused-mail-${VERSION}-webstore.zip"
rm -f "$OUT"
zip -q "$OUT" \
  manifest.json content.css content.js options.html options.js \
  icons/icon16.png icons/icon48.png icons/icon128.png \
  LICENSE PRIVACY.md
echo "built $OUT"
unzip -l "$OUT"
