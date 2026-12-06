# Tailscale Tray

[English](README.md) | **Polski**

Mała aplikacja do zasobnika systemowego w Linuksie dla [Tailscale](https://tailscale.com). Poza zwykłym włączaniem i wyłączaniem potrafi **wyłączać Tailscale na wybranych sieciach** (np. domowych) i **włączać go wszędzie indziej**. Jeden plik w Pythonie, bez kompilacji.

Projekt nieoficjalny, niezwiązany z firmą Tailscale Inc. Inspirowany [mattn/tailscale-systray](https://github.com/mattn/tailscale-systray) (MIT); to osobna implementacja napisana od zera.

Interfejs jest po polsku.

## Co potrafi

- Ikona w zasobniku ze stanem połączenia i pozycja menu do włączania i wyłączania Tailscale.
- **Tryb automatyczny:** zaznacz połączenia (Wi-Fi lub przewodowe) w podmenu „Sieci bez Tailscale”. Na nich Tailscale jest wyłączony, wszędzie indziej włączony. Działa tylko przy zmianie sieci, więc ręczne przełączenie zostaje do następnej zmiany.
- Pauza trybu automatycznego na godzinę.
- Lista Twoich urządzeń. Kliknięcie kopiuje ich adres IP w Tailscale.
- Jedna kopia programu naraz, start po zalogowaniu.

## Wymagania

- Linux z NetworkManager i zasobnikiem obsługującym AppIndicator (XFCE, KDE, GNOME z rozszerzeniem AppIndicator itd.).
- `tailscale` z uprawnieniem dla Twojego użytkownika: `sudo tailscale set --operator=$USER`.
- Python 3 z GTK 3 i Ayatana AppIndicator. W Debianie i Ubuntu:

      sudo apt install python3-gi gir1.2-gtk-3.0 gir1.2-ayatanaappindicator3-0.1 network-manager

## Instalacja

Debian/Ubuntu: pobierz plik `.deb` z [Releases](../../releases/latest), a potem

    sudo apt install ./ts-tray_1.2_all.deb

Program wystartuje przy następnym logowaniu (albo uruchom `ts-tray &`). Inne dystrybucje: `./install.sh`.

Ustawienia są w `~/.config/ts-tray.json`.

## Ikony

Domyślnie używana jest tarcza z siatką kropek (szara, gdy Tailscale jest wyłączony). Żeby użyć własnych ikon, wrzuć `ts-on.png` i `ts-off.png` do `~/.local/share/ts-tray/` i uruchom program ponownie; mają pierwszeństwo. Bez plików PNG używane są standardowe ikony `network-vpn-symbolic` z Twojego motywu.

## Ograniczenia

- Połączenia są rozpoznawane po nazwie w NetworkManager (zwykle to nazwa Wi-Fi), więc obca sieć o tej samej nazwie też wyłączy Tailscale. Profile przewodowe mają często ogólne nazwy („Połączenie przewodowe 1”).
- Sprawdzone na XFCE, Debianie 13 i Tailscale 1.106.

## Licencja

[MIT](LICENSE)
