#!/bin/sh
# Builds ts-tray_<version>_all.deb
set -eu
cd "$(dirname "$0")"
VERSION=1.2
ROOT=build/ts-tray
rm -rf build && mkdir -p "$ROOT/DEBIAN" "$ROOT/usr/share/doc/ts-tray"
install -Dm755 ts-tray "$ROOT/usr/bin/ts-tray"
install -Dm644 icons/ts-on.png "$ROOT/usr/share/ts-tray/ts-on.png"
install -Dm644 icons/ts-off.png "$ROOT/usr/share/ts-tray/ts-off.png"
install -Dm644 ts-tray.desktop "$ROOT/etc/xdg/autostart/ts-tray.desktop"
install -m644 LICENSE "$ROOT/usr/share/doc/ts-tray/copyright"
cat > "$ROOT/DEBIAN/control" <<CONTROL
Package: ts-tray
Version: $VERSION
Architecture: all
Maintainer: notoco <36659110+notoco@users.noreply.github.com>
Depends: python3, python3-gi, gir1.2-gtk-3.0, gir1.2-ayatanaappindicator3-0.1, network-manager
Recommends: tailscale
Section: net
Priority: optional
Homepage: https://github.com/notoco/tailscale-tray
Description: Tailscale tray icon with automatic off on chosen networks
 Tray app for Tailscale. Turns Tailscale off on the NetworkManager
 connections you choose (for example at home) and on everywhere else.
 Unofficial, not affiliated with Tailscale Inc.
CONTROL
find "$ROOT" -type d -exec chmod 755 {} +
dpkg-deb --root-owner-group --build "$ROOT" "ts-tray_${VERSION}_all.deb"
