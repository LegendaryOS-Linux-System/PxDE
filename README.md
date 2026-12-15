# PxDE - pixel-art look & feel dla KDE Plasma 6 (LegendaryOS)

Paleta zdjęta z logo LegendaryOS: granat `#0b0720`, fiolet `#9b4dff`, magenta `#d63cff`, błękit `#4a5cff`, cyan `#4cc9ff`.
Wszystko jest pixelowe: schodkowe rogi, brak antyaliasingu w grafice, kafelki zamiast gradientów.

## Zawartość (`share/`)
| Element | Ścieżka |
|---|---|
| Look-and-Feel (pakiet główny, domyślne ustawienia, splash, layout paneli) | `plasma/look-and-feel/org.legendaryos.pxde` |
| Motyw Plasmy (panel, popupy, tooltip, przyciski, pola tekstowe, pasek zadań) | `plasma/desktoptheme/PxDE` |
| Schemat kolorów | `color-schemes/PxDE.colors` |
| Dekoracje okien (Aurorae, 10 przycisków z glifami 5x5) | `aurorae/themes/PxDE` |
| Przełącznik okien Alt+Tab (siatka z żywymi miniaturami) | `kwin/tabbox/pxde` |
| Kursory pixel-art (Xcursor 24/32/48/64 px, 11 kształtów + aliasy) | `icons/PxDE-Cursors` |
| Tapety 1080p i 4K: *Nebula Peaks*, *Neon Skyline* | `wallpapers/` |
| Konsole: schemat + profil | `konsole/` |
| Czcionki OFL: Pixelify Sans (UI), Silkscreen (tytuły), Press Start 2P (terminal) | `fonts/pxde` |
| Ekran logowania SDDM | `sddm/themes/PxDE` |
| Ikona startu / logo dystrybucji | `icons/hicolor/*/apps` |

## Instalacja
```bash
./install.sh                 # tylko Twój użytkownik, od razu stosuje motyw
sudo ./install.sh --system   # /usr/share + /etc: SDDM + domyślne ustawienia dla nowych kont
DESTDIR=$PWD/rootfs ./install.sh --system   # do budowy obrazu LegendaryOS
./uninstall.sh
```
Potem wyloguj się i zaloguj (kursor, splash i czcionki ładują się przy starcie sesji).
W obrazie atomowym trzymaj to w `/usr/share`, a pliki z `etc/` w `/etc` (`kdedefaults` ustawia PxDE jako domyślny look dla nowych użytkowników).

## Status
Wygenerowane i sprawdzone wizualnie: SVG-i (renderowane), tapety, kursory, paleta, składnia plików INI.
**Nie testowane na żywym Plasma 6**: `Main.qml` przełącznika okien i SDDM, `Splash.qml`, layout panelu (`.js`)
oraz klucze Aurorae. Jeśli któryś element nie zadziała, zacznij od logów `journalctl --user -b | grep -i -E "kwin|plasma"`.
Czcionki mają własne licencje OFL (pliki `OFL-*.txt` obok).
