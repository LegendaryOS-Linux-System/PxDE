#!/usr/bin/env bash
# PxDE look-and-feel installer.
#   ./install.sh                 -> instalacja uzytkownika (~/.local/share), bez SDDM
#   sudo ./install.sh --system   -> /usr/share + /etc (z SDDM i domyslnymi ustawieniami dla nowych uzytkownikow)
#   DESTDIR=/path ./install.sh --system   -> do budowy obrazu LegendaryOS (bez uruchamiania KDE)
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SYSTEM=0; [[ "${1:-}" == "--system" ]] && SYSTEM=1
if (( SYSTEM )); then SHARE="${DESTDIR:-}/usr/share"; ETC="${DESTDIR:-}/etc"
else SHARE="${XDG_DATA_HOME:-$HOME/.local/share}"; ETC=""; fi

echo "==> kopiowanie do $SHARE"
mkdir -p "$SHARE"
for d in color-schemes aurorae kwin konsole wallpapers icons plasma fonts; do
  [[ -d "$HERE/share/$d" ]] && cp -r "$HERE/share/$d" "$SHARE/"
done
if (( SYSTEM )); then
  cp -r "$HERE/share/sddm" "$SHARE/"
  mkdir -p "$ETC"; cp -r "$HERE/etc/." "$ETC/"
fi

if [[ -z "${DESTDIR:-}" ]]; then
  command -v fc-cache >/dev/null && fc-cache -f "$SHARE/fonts" || true
  command -v gtk-update-icon-cache >/dev/null && gtk-update-icon-cache -f -t "$SHARE/icons/hicolor" 2>/dev/null || true
  if (( ! SYSTEM )); then
    command -v kbuildsycoca6 >/dev/null && kbuildsycoca6 >/dev/null 2>&1 || true
    if command -v plasma-apply-lookandfeel >/dev/null; then
      plasma-apply-lookandfeel -a org.legendaryos.pxde || true
      command -v plasma-apply-colorscheme >/dev/null && plasma-apply-colorscheme PxDE || true
      command -v plasma-apply-cursortheme >/dev/null && plasma-apply-cursortheme PxDE-Cursors || true
      command -v plasma-apply-desktoptheme >/dev/null && plasma-apply-desktoptheme PxDE || true
      command -v plasma-apply-wallpaperimage >/dev/null && plasma-apply-wallpaperimage "$SHARE/wallpapers/PxDE-Nebula/contents/images/1920x1080.png" || true
    fi
    # ustawienia, ktorych look-and-feel nie ruszy samo
    if command -v kwriteconfig6 >/dev/null; then
      kwriteconfig6 --file kwinrc --group TabBox --key LayoutName pxde
      kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.kwin.aurorae
      kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme __aurorae__svg__PxDE
      kwriteconfig6 --file konsolerc --group "Desktop Entry" --key DefaultProfile PxDE.profile
      command -v qdbus6 >/dev/null && qdbus6 org.kde.KWin /KWin reconfigure || true
    fi
  fi
  echo "==> gotowe. Wyloguj sie i zaloguj ponownie, zeby wszystko zaskoczylo (kursor, splash, czcionki)."
else
  echo "==> gotowe (DESTDIR=$DESTDIR)"
fi
