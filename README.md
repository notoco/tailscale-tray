# Tailscale Tray

**English** | [Polski](README.pl.md)

A small Linux system-tray app for [Tailscale](https://tailscale.com) that can also **turn Tailscale off on networks you choose** (for example at home) and **on everywhere else**. One Python file, no build step.

Unofficial project, not affiliated with Tailscale Inc. Inspired by [mattn/tailscale-systray](https://github.com/mattn/tailscale-systray) (MIT); this is a separate implementation written from scratch.

The interface is in Polish.

## Features

- Tray icon with the connection state; menu item to turn Tailscale on or off.
- **Automatic mode:** tick the connections (Wi-Fi or wired) in the "Sieci bez Tailscale" submenu. On them Tailscale is turned off, anywhere else it is turned on. It acts only when the network changes, so a manual toggle stays until the next change.
- One-hour pause of the automatic mode.
- List of your devices; clicking one copies its Tailscale IP.
- Single instance, starts at login.

## Requirements

- Linux with NetworkManager and a tray that supports AppIndicator (XFCE, KDE, GNOME with the AppIndicator extension, ...).
- `tailscale` with your user allowed to control it: `sudo tailscale set --operator=$USER`.
- Python 3 with GTK 3 and Ayatana AppIndicator. On Debian/Ubuntu:

      sudo apt install python3-gi gir1.2-gtk-3.0 gir1.2-ayatanaappindicator3-0.1 network-manager

## Installation

Debian/Ubuntu: download the `.deb` from [Releases](../../releases/latest), then

    sudo apt install ./ts-tray_1.3_all.deb

It starts at your next login (or run `ts-tray &`). Other distributions: `./install.sh`.

Settings live in `~/.config/ts-tray.json`.

## Icons

A shield with a grid of dots is used by default (grey when Tailscale is off). For different icons, put `ts-on.png` and `ts-off.png` into `~/.local/share/ts-tray/` and restart the app; they take precedence. Without any PNG files the standard `network-vpn-symbolic` icons of your icon theme are used.

## Limitations

- Connections are matched by their NetworkManager name (usually the Wi-Fi name), so a foreign network with the same name will also turn Tailscale off. Wired profiles often have generic names ("Wired connection 1").
- Tested on XFCE, Debian 13, Tailscale 1.106.

## License

[MIT](LICENSE)
