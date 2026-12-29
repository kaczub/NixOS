#!/usr/bin/env bash
set -euo pipefail

# Opis po lewej, ścieżka do podglądu i edycji po prawej.
catalog() {
  cat <<'FILES'
Mac       Przypięte aplikacje Docka i PATH|hm-modules/darwin/default.nix
Mac       Wygląd Docka, Finder, klawiatura|hosts/mac-mini/defaults.nix
Mac       Homebrew i App Store|hosts/mac-mini/homebrew.nix
Mac       System, konto i fonty|hosts/mac-mini/configuration.nix
Mac       Ghostty, kolory i Option|hm-modules/darwin/ghostty.nix
Mac       Fastfetch|hm-modules/darwin/fastfetch.jsonc
Wspólne   Profil, autor Git i hosty|flake.nix
Wspólne   Home Manager|home.nix
Wspólne   Git i Delta|hm-modules/shared/git.nix
Wspólne   Fish, Hydro i skróty|hm-modules/shared/fish.nix
Wspólne   Neovim|hm-modules/shared/neovim.nix
Wspólne   Pakiety i Yazi|hm-modules/shared/packages.nix
Wspólne   direnv|hm-modules/shared/direnv.nix
Linux     System ThinkPada|hosts/thinkpad/configuration.nix
Linux     Sprzęt i energia|hosts/thinkpad/hardware.nix
Linux     Usługi, sieć i rozruch|hosts/shared/system.nix
Linux     Pulpit i logowanie|hosts/shared/desktop.nix
Linux     Aplikacje|hm-modules/linux/packages.nix
Linux     niri, reguły okien|hm-modules/linux/niri/default.nix
Linux     niri, skróty|hm-modules/linux/niri/binds.nix
Linux     niri, układ okien|hm-modules/linux/niri/layout.nix
Linux     niri, klawiatura i mysz|hm-modules/linux/niri/input.nix
Linux     niri, monitory|hm-modules/linux/niri/outputs.nix
Linux     Noctalia, integracje|hm-modules/linux/noctalia/default.nix
Linux     Noctalia, eksport ustawień GUI|hm-modules/linux/noctalia/gui.toml
Linux     Kitty|hm-modules/linux/kitty.nix
Linux     GTK i ikony|hm-modules/linux/gtk.nix
Skrypty   Synchronizacja Docka|scripts/sync-dock.py
Skrypty   Polecenia Make|Makefile
Skrypty   Menu|scripts/menu.sh
Skrypty   Diagnostyka|scripts/doctor.sh
Skrypty   Przeglądarka konfiguracji|scripts/config.sh
Skrypty   Eksport Noctalii|scripts/noctalia-export.sh
FILES
}

if [[ ! -t 0 || ! -t 1 ]] || ! command -v fzf >/dev/null; then
  catalog | sed 's/|/  →  /'
  exit 0
fi

selection=$(catalog | SHELL=/bin/bash FZF_DEFAULT_OPTS= FZF_DEFAULT_OPTS_FILE= fzf \
  --layout=reverse --border=rounded --border-label=' Konfiguracja ' \
  --delimiter='[|]' --with-nth=1 --prompt='Szukaj › ' \
  --header='Enter  Neovim    Ctrl-O  VS Code    Esc  wróć' --expect=ctrl-o \
  --preview-window='right,55%,wrap,<105(down,55%,wrap)' \
  --preview='echo {2}; echo; if command -v bat >/dev/null; then bat --color=always --style=numbers -- {2}; else cat {2}; fi') || {
    status=$?
    [[ $status == 130 || $status == 1 ]] && exit 0
    exit "$status"
  }

file=${selection##*|}
if [[ $selection == ctrl-o* ]]; then
  code "$file"
else
  nvim "$file"
fi
