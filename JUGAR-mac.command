#!/bin/bash
cd "$(dirname "$0")"
GAME="file://$PWD/index.html"
FLAGS=(--app="$GAME" --user-data-dir="$TMPDIR/ProjectChampionProfile" --autoplay-policy=no-user-gesture-required --window-size=1280,760 --no-first-run)
for APP in "Google Chrome" "Microsoft Edge" "Brave Browser"; do
  if [ -d "/Applications/$APP.app" ]; then open -na "$APP" --args "${FLAGS[@]}"; exit 0; fi
done
echo "Instala Google Chrome o Microsoft Edge y vuelve a abrir este archivo."; read -n1 -r -p "Pulsa una tecla..."
