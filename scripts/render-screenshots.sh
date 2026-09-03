#!/usr/bin/env bash
# Re-render the Web Store screenshots (1280x800) from store-assets/source/*.html.
# Synthetic data only — never point these at a real Gmail account.
set -euo pipefail
cd "$(dirname "$0")/.."
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
shot() {
  "$CHROME" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --window-size=1280,800 --virtual-time-budget=3000 \
    --screenshot="store-assets/screenshots/$2" "file://$PWD/store-assets/source/$1" 2>/dev/null
  echo "rendered store-assets/screenshots/$2"
}
shot fake-inbox.html focused-inbox-1280x800.png
shot settings.html    settings-1280x800.png
