#!/usr/bin/env bash
# Re-render the Web Store screenshots (1280x800) from store-assets/source/*.html.
# Synthetic data only — never point these at a real Gmail account.
set -euo pipefail
cd "$(dirname "$0")/.."
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
shot() { # <source html> <out path> <width> <height>
  "$CHROME" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --window-size="$3,$4" --virtual-time-budget=3000 \
    --screenshot="$2" "file://$PWD/store-assets/source/$1" 2>/dev/null
  echo "rendered $2"
}
shot fake-inbox.html store-assets/screenshots/focused-inbox-1280x800.png 1280 800
shot settings.html   store-assets/screenshots/settings-1280x800.png     1280 800
shot promo.html      store-assets/promo/small-promo-440x280.png         440  280
