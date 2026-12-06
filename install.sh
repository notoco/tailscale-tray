#!/bin/sh
# Installs ts-tray for the current user and starts it automatically at login (XFCE/GNOME/KDE autostart).
set -eu
cd "$(dirname "$0")"
install -Dm755 ts-tray "$HOME/.local/bin/ts-tray"
mkdir -p "$HOME/.config/autostart"
cat > "$HOME/.config/autostart/ts-tray.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Tailscale tray
Comment=Tailscale in the tray with automatic off on chosen networks
Exec=$HOME/.local/bin/ts-tray
X-GNOME-Autostart-Delay=2
Terminal=false
DESKTOP
echo "Installed. Start it now with: ts-tray &"
