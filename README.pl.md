# Tailscale Tray

[English](README.md) | **Polski**

Mała aplikacja do zasobnika systemowego w Linuksie dla [Tailscale](https://tailscale.com). Poza zwykłym włączaniem i wyłączaniem potrafi **wyłączać Tailscale na wybranych sieciach** (np. domowych) i **włączać go wszędzie indziej**. Jeden plik w Pythonie, bez kompilacji.

Projekt nieoficjalny, niezwiązany z firmą Tailscale Inc. Inspirowany [mattn/tailscale-systray](https://github.com/mattn/tailscale-systray) (MIT); to osobna implementacja napisana od zera.

Interfejs jest po polsku.

## Co potrafi

- Ikona w zasobniku ze stanem połączenia i pozycja menu do włączania i wyłączania Tailscale.
- **Tryb automatyczny:** na wybranych sieciach Wi-Fi (lub połączeniach przewodowych) Tailscale jest wyłączony, wszędzie indziej włączony. Działa tylko przy zmianie sieci, więc ręczne przełączenie zostaje do następnej zmiany.
- Pauza trybu automatycznego na godzinę.
- Lista Twoich urządzeń. Kliknięcie kopiuje ich adres IP w Tailscale.
- Sieci wybierasz spośród zapisanych w NetworkManager.
- Jedna kopia programu naraz, start po zalogowaniu.

## Wymagania

- Linux z NetworkManager i zasobnikiem obsługującym AppIndicator (XFCE, KDE, GNOME z rozszerzeniem AppIndicator itd.).
- `tailscale` z uprawnieniem dla Twojego użytkownika: `sudo tailscale set --operator=$USER`.
- Python 3 z GTK 3 i Ayatana AppIndicator. W Debianie i Ubuntu:

      sudo apt install python3-gi gir1.2-gtk-3.0 gir1.2-ayatanaappindicator3-0.1 network-manager

## Instalacja

    ./install.sh
    ts-tray &

Ustawienia są w `~/.config/ts-tray.json`.

## Ikony

Domyślnie używane są proste, wbudowane ikony. Żeby użyć własnych, wrzuć `ts-on.png` i `ts-off.png` do `~/.local/share/ts-tray/` i uruchom program ponownie.

## Ograniczenia

- Sieci są rozpoznawane tylko po nazwie. Obca sieć o tej samej nazwie też wyłączy Tailscale.
- Połączenia przewodowe są rozpoznawane po nazwie profilu w NetworkManager, która często jest ogólna („Połączenie przewodowe 1”).
- Sprawdzone na XFCE, Debianie 13 i Tailscale 1.106.

## Licencja

[MIT](LICENSE)
