#!/usr/bin/env bash
set -eu

ok=0 warnings=0 errors=0
check() {
  local level=$1 label=$2
  shift 2
  if "$@" >/dev/null 2>&1; then
    printf '  ✓  %s\n' "$label"
    ok=$((ok+1))
  elif [[ $level == required ]]; then
    printf '  ✗  %s\n' "$label"
    errors=$((errors+1))
  else
    printf '  !  %s\n' "$label"
    warnings=$((warnings+1))
  fi
}

printf '\n  ❄  %s  ·  %s / %s\n\n' "$1" "$(uname -s)" "$(uname -m)"
check required 'Nix w PATH' nix --version
check required 'Plik flake.lock' test -s flake.lock
check required 'Poprawna składnia flake.nix' nix-instantiate --parse flake.nix
check optional 'Aktywna konfiguracja systemu' test -d /run/current-system
case $(uname -s) in
  Darwin)
    check optional 'nix-darwin' command -v darwin-rebuild
    check optional 'Homebrew' test -x /opt/homebrew/bin/brew
    check optional 'Ghostty' test -d /Applications/Ghostty.app
    check optional 'Konfiguracja Ghostty' test -s "${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/config"
    ;;
  Linux)
    check optional 'NixOS' command -v nixos-rebuild
    check optional 'niri' command -v niri
    check optional 'Noctalia' command -v noctalia
    ;;
esac
printf '\n  Terminal i Git\n\n'
for tool in fish fzf yazi nvim delta nom nvd; do
  check optional "$tool" command -v "$tool"
done
check optional 'Nazwa autora Git' git config --get user.name
check optional 'E-mail Git' git config --get user.email
printf '\n  OK %d   Do sprawdzenia %d   Błędy %d\n' "$ok" "$warnings" "$errors"
if (( warnings )); then
  printf '  ! oznacza brak lub niedostępność w bieżącej sesji. Po aktywacji otwórz nowy terminal.\n'
fi
printf '\n'
(( errors == 0 ))
