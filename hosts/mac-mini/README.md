# Mac mini M4 — nix-darwin

[← Wróć do indexu](../../README.md) · **Polski** · [English](README.en.md)

Mac mini M4 (Apple Silicon), macOS 27, Determinate Nix + nix-darwin + Home
Manager. Ten dokument opisuje **instalację od zera** i utrzymanie maszyny.

![Mac mini M4 — pulpit z fastfetch i nix-darwin](../../docs/images/mac-mini.jpg)

## Spis treści

- [Przegląd](#przegląd)
- [Instalacja od zera](#instalacja-od-zera)
- [Co jest zarządzane](#co-jest-zarządzane)
- [Homebrew: casks, brews i cleanup](#homebrew-casks-brews-i-cleanup)
- [Ręczna instalacja aplikacji](#ręczna-instalacja-aplikacji)
- [macOS defaults](#macos-defaults)
- [Tapety](#tapety)
- [Fish, Ghostty, fastfetch](#fish-ghostty-fastfetch)
- [Utrzymanie](#utrzymanie)
- [Troubleshooting](#troubleshooting)
- [Sprawdzenie konfiguracji](#sprawdzenie-konfiguracji)
- [Linki](#linki)

## Przegląd

| Element | Wartość |
|---|---|
| Sprzęt | Mac mini M4, `aarch64-darwin` |
| System | macOS 27 |
| Nix | Determinate Nix (`determinate-nixd`) |
| Zarządzanie | nix-darwin + Home Manager |
| `system.stateVersion` | `7` (integer, nie `"26.05"`) |
| GUI | Homebrew casks |
| CLI | nixpkgs + kilka brews |
| Terminal | Ghostty + fish |

## Instalacja od zera

> Zakładamy czysty macOS, konto administratora i dostęp do internetu.
> Wszystko poniżej wykonujesz jako swój użytkownik, nie jako root.

```mermaid
flowchart LR
    HB[Homebrew] --> DN[Determinate Nix]
    DN --> BUILD[make mac-build]
    BUILD --> SW[make mac]
    SW --> FISH[chsh fish]
    FISH --> OUT[logout / restart]
    OUT --> MAN[manual: Apple Watch, locale, Control Center]
```

### 1. Wymagania wstępne

Opcjonalnie, ale przydatne dla niektórych buildów:

```console
xcode-select --install
```

### 2. Homebrew

nix-darwin **nie instaluje Homebrew** — tylko nim zarządza. Zainstaluj je
najpierw (Apple Silicon → `/opt/homebrew`):

```console
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Dodaj brew do zsh (fish dostanie integrację później z nix-darwin):

```console
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
brew --version
```

### 3. Determinate Nix

```console
curl -fsSL https://install.determinate.systems/nix | sh -s -- install
```

Otwórz nowy terminal i sprawdź:

```console
nix --version
```

### 4. Repozytorium

```console
git clone <adres-repo> ~/Documents/NixOS
cd ~/Documents/NixOS
```

### 5. Zbuduj konfigurację z lockfile’a

`make mac-build` buduje system z wersjami przypiętymi w `flake.lock`.
Link `./result` wskazuje wynik. Gdy dostępny jest `nom`, zobaczysz postęp
w nix-output-monitor. Pierwszy build działa przez `nix build`. Aktywacja
używa `darwin-rebuild` z flake’a.

```console
make mac-build
```

### 6. Pierwszy switch

Przed pierwszym switchem zaloguj się w Mac App Store, żeby Homebrew mógł
zainstalować [aplikacje z `masApps`](#mac-app-store-masapps).

```console
make mac
```

Pierwszy switch aktywuje konfigurację i instaluje zadeklarowane aplikacje.

### 7. Fish jako powłoka logowania

```console
chsh -s /run/current-system/sw/bin/fish
```

### 8. Wyloguj się i zaloguj ponownie

To domyka ustawienia, które procesy czytają przy starcie: dark mode, akcent,
Liquid Glass i część Finder/Control Center.

### 9. Uprawnienia macOS

Przy pierwszym `darwin-rebuild` mogą pojawić się dialogi TCC. W razie potrzeby:

- **Full Disk Access** dla terminala/Ghostty, jeśli `darwin-rebuild` zmienia
  chronione pliki użytkownika.

### 10. Kroki ręczne (poza Nixem)

| Co | Gdzie |
|---|---|
| Apple Watch unlock | System Settings → Login Password → Apple Watch |
| Układ klawiatury PL | System Settings → Keyboard |
| Locale / region | System Settings → General → Language & Region |
| Kolejność i rozmiary Control Center | System Settings → Menu Bar / Control Center |
| „Show When Active” dla Focus/Mirroring/Display/Sound/Now Playing | System Settings → Menu Bar |
| Timer w menu barze | System Settings → Menu Bar (jeśli dostępny) |
| Aplikacje poza Nixem | [Ręczna instalacja aplikacji](#ręczna-instalacja-aplikacji) |
| FileVault i Gatekeeper | System Settings → Privacy & Security |

Apple Watch unlock wymaga tego samego Apple Account, 2FA, Wi-Fi/BT i kodu na
zegarku. To parowanie kluczy, nie zwykły preference — dlatego nie ma tego
w `defaults`.

### 11. Weryfikacja

```console
darwin-version
fish --version
fastfetch
brew list --cask | wc -l
spctl --status
defaults read -g NSGlassTintAmount
```

## Co jest zarządzane

| Plik | Zawartość |
|---|---|
| `hosts/mac-mini/configuration.nix` | `hostPlatform`, `stateVersion = 7`, hostname, `primaryUser`, fish, fonty, pakiety systemowe |
| `hosts/mac-mini/home.nix` | Home Manager + `hm-modules/darwin` |
| `hosts/mac-mini/homebrew.nix` | caski, formuły, `masApps`, `onActivation.cleanup` |
| `hosts/mac-mini/defaults.nix` | `system.defaults`, klawiatura |
| `hm-modules/darwin/default.nix` | PATH fisha |
| `hm-modules/darwin/ghostty.nix` | konfiguracja Ghostty |
| `hm-modules/darwin/fastfetch.nix` | symlink do configu fastfetch |
| `hm-modules/darwin/fastfetch.jsonc` | logo `macos_small`, moduły OS/CPU/RAM/disk |
| `home.nix` (root) | wspólna baza HM: stateVersion, shared |

## Homebrew: casks, brews i cleanup

```nix
homebrew = {
  enable = true;
  enableFishIntegration = true;
  onActivation = {
    cleanup = "none";
    autoUpdate = false;
    upgrade = false;
  };
};
```

### Casks

Lista jest w [homebrew.nix](homebrew.nix). Cask `chatgpt` instaluje aplikację
ChatGPT z Codexem, a `codex` dodaje osobne polecenie w terminalu.

### Brews

`f3`, `gh`, `mpv`, `nicotine-plus`, `nmap`, `node`, `uv`. Nicotine+ uruchomisz poleceniem `nicotine`.

Reszta CLI (`bat`, `eza`, `fastfetch`, `fish`, `fzf`, `lazygit`, `zoxide`)
jest z Nixa.


### Mac App Store (`masApps`)

Przed pierwszym switchem zaloguj się w Mac App Store na swoje konto Apple.
nix-darwin wpisuje identyfikatory aplikacji do Brewfile. Homebrew Bundle używa
`mas`, żeby doinstalować Amphetamine i uBlock Origin Lite. Jeśli App Store
poprosi o potwierdzenie, pobierz aplikację raz w sklepie. Po instalacji włącz
uBlock Origin Lite w Safari → Ustawienia → Rozszerzenia.

### `onActivation.cleanup`

| Wartość | Co robi |
|---|---|
| `"none"` | Nie rusza pakietów spoza Brewfile. **Obecne ustawienie.** |
| `"check"` | Sprawdza, czy nie ma pakietów/tapów spoza Brewfile. Jeśli są — **przerywa aktywację** i wypisuje listę. Niczego nie usuwa. |
| `"uninstall"` | Usuwa pakiety spoza Brewfile (`brew uninstall`). |
| `"zap"` | Usuwa pakiety i pozostałości po caskach, w tym powiązane pliki aplikacji. |

`"check"` to weryfikacja, nie sprzątanie. Warto ją włączyć **po ustabilizowaniu
listy** (albo na czystej maszynie), bo:

- wyłapuje ręczne `brew install` spoza repo,
- wyłapuje stare casks i tapy,
- wyłapuje zależności osierocone po pakietach spoza Brewfile,
- przy błędzie **przerywa cały switch**, więc inne zmiany też się nie zastosują.

## Ręczna instalacja aplikacji

Te aplikacje instalujesz ręcznie.

| Aplikacja | Skąd |
|---|---|
| FileZilla | [FileZilla Client, Apple Silicon](https://filezilla-project.org/download.php?show_all=1) |
| qBittorrent | [Oficjalne wydania](https://www.qbittorrent.org/download). Cask Homebrew jest wyłączony. |
| DaVinci Resolve | [Instalator Blackmagic Design](https://www.blackmagicdesign.com/products/davinciresolve) |
| Adobe Lightroom | Adobe Creative Cloud i konto Adobe. Homebrew udostępnia instalator `adobe-creative-cloud`. |
| Microsoft Office LTSC (Word, Excel, PowerPoint) | Microsoft 365 admin center i VL Serializer do aktywacji. Cask `microsoft-office` może zainstalować Office. |
| DisableCtrlClick | Instalacja ręczna |
| Python | [python.org](https://www.python.org/downloads/macos/) |

## macOS defaults

Zarządzane w `hosts/mac-mini/defaults.nix`.

| Ustawienie | Klucz / efekt |
|---|---|
| Dock na dole, bez autohide | `orientation = "bottom"`, `autohide = false` |
| Rozmiar / powiększenie | `tilesize = 55` (35%), `largesize = 61` (40%), `magnification = true` |
| Minimalizacja efektem dżina | `mineffect = "genie"` |
| Dwuklik w pasek: wypełnienie | `AppleActionOnDoubleClick = "Maximize"` |
| Bez ostatnich/sugerowanych | `show-recents = false` |
| Hot corner lewy górny | `wvous-tl-corner = 2` + `wvous-tl-modifier = 0` |
| Finder: rozszerzenia, foldery na górze | `AppleShowAllExtensions`, `_FXSortFoldersFirst` |
| Finder: szukaj w bieżącym folderze | `FXDefaultSearchScope = "SCcf"` |
| Finder: Cmd+Q | `QuitMenuItem = true` |
| Dark mode | `AppleInterfaceStyle = "Dark"` |
| Graphite accent | `AppleAccentColor = -1` |
| Liquid Glass ~75% | `NSGlassTintAmount = 0.75` |
| Key repeat | `KeyRepeat = 2`, `InitialKeyRepeat = 15` |
| Bez autokorekty tekstu | `NSAutomatic* = false` (6 kluczy) |
| Screenshoty do schowka | `screencapture.target = "clipboard"` |
| Caps Lock → Escape | `system.keyboard` |

### Co wymaga ręki

- **Ikony na pulpicie** — domyślnie widoczne; jeśli były ukryte:
  `defaults write com.apple.WindowManager StandardHideDesktopIcons -bool false`
  (potem `killall Finder`).
- **Apple Watch unlock** — parowanie, nie `defaults`.
- **Control Center** — kolejność, rozmiary i część „Show When Active” są
  w binarnych blobach macOS 27 (`BentoBoxCustomizationState`,
  `bentoboxes.*.plist`). nix-darwin tego nie ustawia.
- **Menu bar** — Focus, Screen Mirroring, Display, Sound, Now Playing, Timer:
  brak stabilnego klucza; ustaw ręcznie.
- **Locale i klawiatura PL** — `com.apple.HIToolbox` nie jest zarządzane.
- **Gatekeeper** — ustawiasz w System Settings → Privacy & Security.

### Odświeżanie

- Dock jest restartowany przez `darwin-rebuild` — zmiany widoczne od razu.
- Finder: `killall Finder`.
- Dark mode, akcent, Liquid Glass — najlepiej wylogować się.
- Ręczna zmiana suwaka w UI zostanie nadpisana przy następnym switchu dla
  kluczy zarządzanych przez Nix.

## Tapety

[revaljonathan/wallpapers](https://github.com/revaljonathan/wallpapers)

## Aplikacje w Docku

Kolejność zmienisz w `dockApps` w [module Darwina](../../hm-modules/darwin/default.nix).
Podczas aktywacji Home Manager zastępuje przypięte aplikacje dostępnymi pozycjami
z listy. Ręcznie dodane ikony spoza listy znikną z Docka. Programy pozostaną
na dysku, a katalogi pozostaną przypięte. Po doinstalowaniu aplikacji wykonaj
ponownie `make mac`. Jeśli nie ma żadnej aplikacji z listy, obecny układ zostaje.

## Fish, Ghostty, fastfetch

- Fish i pluginy: [docs/fish.md](../../docs/fish.md).
- Ghostty: SF Mono 13 + JetBrains Nerd Font fallback, stały ciemny schemat
  (#1f2428 tło), frosted glass, krycie 90%, odstępy 16 × 14 px.
- Fastfetch: `hm-modules/darwin/fastfetch.jsonc`, logo `macos_small`.

Lewy Option działa jako Alt. Prawy Option zostaje do wpisywania polskich znaków.
Po aktywacji otwórz nową sesję Fish i wypróbuj `ll`, `gs`, `y` i `v`.

## Utrzymanie

Wpisz `make`, by otworzyć menu, lub `make help`, by zobaczyć listę poleceń.
Po pierwszej aktywacji `make diff` buduje system i przez nvd porównuje
`/run/current-system` z `./result`. To porównanie pakietów Nix. Zmiany
Homebrew i preferencji macOS sprawdź osobno przez `git diff`.
Aby zastosować zmiany, użyj `make mac`.

```console
make mac           # darwin-rebuild switch
make mac-build     # sam build
make mac-rollback  # poprzednia generacja
make check-all     # nix flake check --no-build --all-systems
```

Aktualizacja wejść:

```console
nix flake update nixpkgs home-manager nix-darwin
make check-all
make mac-build
```

Determinate Nix aktualizuje się poza flakiem:

```console
sudo determinate-nixd upgrade
determinate-nixd version
```

GC jest automatyczny (Determinate trzyma ok. 30 GB / 5–20% wolnego miejsca).
`nix.gc` i `nix.settings` są wyłączone, bo `nix.enable = false`.

## Troubleshooting

**Nix jest zainstalowany w innym miejscu**

`make mac-build` i `make mac` domyślnie używają ścieżki Determinate Nix.
W razie potrzeby ustaw `DARWIN_NIX` na pełną ścieżkę do programu `nix`.

**`brew: command not found`**
Homebrew nie jest instalowane przez nix-darwin. Zainstaluj je i dodaj
`brew shellenv` do zsh.

**`cleanup = "check"` przerywa switch**
To zamierzone. Wypisze pakiety/tapy spoza Brewfile. Dodaj je do
`homebrew.nix` albo usuń z brew.

**`flake.lock` nie ma inputów**
Po zmianie `flake.nix`:

```console
nix flake lock
```

**Fish nie jest powłoką logowania**
Sprawdź `/etc/shells` i wykonaj `chsh -s /run/current-system/sw/bin/fish`.
`environment.shells` w `configuration.nix` dodaje tam fisha.

**Defaults nie działają**
Dock restartuje się sam; Finder wymaga `killall Finder`; dark mode, akcent
i Liquid Glass — wylogowania.

## Sprawdzenie konfiguracji

Czy wszystko jest w gicie:

```console
git status --short
git ls-files --others --exclude-standard
```

Pliki `??` nie są widoczne dla flake'a — dodaj je przed testem:

```console
git add -A
```

Ewaluacja obu hostów:

```console
make check-all
```

Każdy host zbuduj na jego platformie.

```console
make mac-build    # macOS
make linux-build  # NixOS
```

## Linki

- [nix-darwin options](https://nix-darwin.github.io/nix-darwin/manual/)
- [Determinate Nix](https://docs.determinate.systems/determinate-nix/)
- [Home Manager options](https://home-manager-options.extranix.com/)
- [Ghostty config](https://ghostty.org/docs/config)
- [Homebrew casks](https://formulae.brew.sh/cask/)
- [Apple: zmiana ustawień Appearance](https://support.apple.com/guide/mac-help/change-appearance-settings-mchlp1225/mac)
