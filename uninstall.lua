#!/usr/bin/env bash
set -euo pipefail
SHARE="${XDG_DATA_HOME:-$HOME/.local/share}"
rm -rf "$SHARE/plasma/desktoptheme/PxDE" "$SHARE/plasma/look-and-feel/org.legendaryos.pxde" \
       "$SHARE/color-schemes/PxDE.colors" "$SHARE/aurorae/themes/PxDE" "$SHARE/kwin/tabbox/pxde" \
       "$SHARE/icons/PxDE-Cursors" "$SHARE/konsole/PxDE."* "$SHARE/wallpapers/PxDE-Nebula" "$SHARE/wallpapers/PxDE-Skyline" \
       "$SHARE/fonts/pxde"
command -v plasma-apply-lookandfeel >/dev/null && plasma-apply-lookandfeel -a org.kde.breezedark.desktop || true
echo "PxDE usuniete. Wyloguj sie i zaloguj."
