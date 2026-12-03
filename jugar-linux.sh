#!/bin/bash
cd "$(dirname "$0")"
GAME="file://$PWD/index.html"
for B in google-chrome chromium chromium-browser microsoft-edge brave-browser; do
  if command -v $B >/dev/null; then exec $B --app="$GAME" --user-data-dir="/tmp/ProjectChampionProfile" --autoplay-policy=no-user-gesture-required --window-size=1280,760; fi
done
echo "Instala Chrome, Chromium o Edge."
