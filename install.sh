#!/bin/sh
# Installs ts-tray for the current user and starts it at login. (On Debian/Ubuntu you can use the .deb instead.)
set -eu
cd "$(dirname "$0")"
install -Dm755 ts-tray "$HOME/.local/bin/ts-tray"
mkdir -p "$HOME/.config/autostart"
sed "s|^Exec=.*|Exec=$HOME/.local/bin/ts-tray|" ts-tray.desktop > "$HOME/.config/autostart/ts-tray.desktop"
echo "Installed. Start it now with: ts-tray &"
