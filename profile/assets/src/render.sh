#!/usr/bin/env bash
# Renders the profile images from art.html with headless Chrome at 2x.
set -euo pipefail
cd "$(dirname "$0")"
shot() { # name width height
  google-chrome --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=2 \
    --default-background-color=00000000 --virtual-time-budget=4000 \
    --window-size="$2,$3" --screenshot="../$1.png" "file://$PWD/art.html?art=$1" >/dev/null 2>&1
}
shot banner-light 880 300
shot banner-dark 880 300
shot door-a 434 230
shot door-b 434 230
