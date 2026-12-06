#!/bin/sh
# Installs ts-tray for the current user and starts it at login. (On Debian/Ubuntu you can use the .deb instead.)
set -eu
cd "$(dirname "$0")"
install -Dm755 ts-tray "$HOME/.local/bin/ts-tray"
install -Dm644 -t "$HOME/.local/share/ts-tray" icons/ts-on.png icons/ts-off.png
mkdir -p "$HOME/.config/autostart"
sed "s|^Exec=.*|Exec=$HOME/.local/bin/ts-tray|" ts-tray.desktop > "$HOME/.config/autostart/ts-tray.desktop"
echo "Installed. Start it now with: ts-tray &"
