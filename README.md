# NixOS + nix-darwin

**Polski** · [English](README.en.md)

Dwa komputery, jedna konfiguracja Nix. Na obu używam Fish z Hydro, Yazi i Neovim.
Każdy komputer ma własny pulpit i terminal.

| [ThinkPad T490](hosts/thinkpad/README.md) | [Mac mini M4](hosts/mac-mini/README.md) |
|:---:|:---:|
| [![NixOS z niri i Kitty](docs/images/thinkpad.png)](docs/images/thinkpad.png) | [![macOS z Ghostty](docs/images/mac-mini.jpg)](docs/images/mac-mini.jpg) |
| NixOS · niri · Noctalia · Kitty | macOS · nix-darwin · Ghostty |

## Od czego zacząć?

Na nowym komputerze skorzystaj z instrukcji dla [Maca](hosts/mac-mini/README.md)
lub [ThinkPada](hosts/thinkpad/README.md). Przy pierwszej instalacji na własnym
sprzęcie sprawdź dane konta w [flake.nix](flake.nix) i konfigurację hosta.

W katalogu repozytorium wpisz **`make`**. Menu dobiera akcje do systemu.
Zacznij pisać nazwę, wybierz strzałkami i naciśnij Enter. Po wykonaniu akcji
Enter wraca do menu, a `q` kończy pracę. Esc zamyka listę. Bez fzf zobaczysz pomoc.

![Menu make na macOS z zaznaczoną diagnostyką komputera](docs/images/make-tui.png)

| Chcę… | Polecenie |
|---|---|
| Znaleźć ustawienie i podejrzeć kod | `make config` |
| Sprawdzić dostępne narzędzia | `make doctor` |
| Zobaczyć zmienione pliki | `make changes` |
| Sprawdzić obie konfiguracje bez budowania | `make check-all` |
| Zbudować i porównać pakiety z aktywnym systemem | `make diff` |
| Zastosować zmiany | `make mac` na Macu lub `make update` na NixOS |
| Sprawdzić generacje i rozmiar aktywnego systemu | `make generations` i `make size` |

Menu pyta o potwierdzenie przed zmianami. Bezpośrednie polecenia pomijają
to pytanie. `make update-flake` aktualizuje zależności w `flake.lock`.

## Gdzie coś zmienić?

- [Mac mini](hosts/mac-mini/README.md) — Dock, Finder, Homebrew i Ghostty.
- [ThinkPad](hosts/thinkpad/README.md) — skróty niri, panel Noctalii i sprzęt.
- [Terminal](docs/fish.md) — skróty Fish, wtyczki i nawigacja przez Yazi.
- [Architektura](docs/architecture.md) — podział modułów i wspólny profil użytkownika.
- [Słowniczek](docs/glossary.md) · [Tapety](https://github.com/revaljonathan/wallpapers)
