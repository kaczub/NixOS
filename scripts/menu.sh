#!/usr/bin/env bash
set -euo pipefail

mode=$1
host=$2
make_bin=$3
platform=$(uname -s)

# Pierwsza kolumna jest też nazwą celu Make.
actions() {
  printf '%-15s %s\n' \
    doctor 'Diagnostyka tego komputera' \
    config 'Przeglądaj i otwieraj konfigurację' \
    changes 'Pokaż zmiany w repozytorium' \
    generations 'Wyświetl generacje systemu' \
    size 'Rozmiar systemu z zależnościami' \
    check-all 'Sprawdź obie konfiguracje'
  case "$platform" in
    Darwin)
      printf '%-15s %s\n' \
        mac-build 'Zbuduj macOS bez aktywacji' \
        diff 'Zbuduj i porównaj z aktywnym systemem' \
        mac 'Aktywuj konfigurację macOS' \
        mac-rollback 'Przywróć poprzednią generację'
      ;;
    Linux)
      printf '%-15s %s\n' \
        linux-build 'Zbuduj NixOS bez aktywacji' \
        diff 'Zbuduj i porównaj z aktywnym systemem' \
        test 'Aktywuj do restartu' \
        update 'Aktywuj konfigurację NixOS' \
        noctalia-export 'Zapisz ustawienia Noctalii w repo'
      ;;
  esac
  printf '%-15s %s\n' \
    fmt 'Sformatuj pliki Nix' \
    update-flake 'Zaktualizuj flake.lock' \
    clean 'Usuń nieużywane ścieżki Nixa'
}

title="$host  ·  $platform / $(uname -m)"
if [[ $mode == help || ! -t 0 || ! -t 1 ]] || ! command -v fzf >/dev/null; then
  printf '\n  ❄  %s\n\n' "$title"
  actions | sed 's/^/  make /'
  printf '\n'
  exit 0
fi

while true; do
  selection=$(actions | FZF_DEFAULT_OPTS= FZF_DEFAULT_OPTS_FILE= fzf --no-multi --layout=reverse --height='~21' \
    --border=rounded --border-label="  ❄  $title  " --padding=1,2 \
    --prompt='Szukaj  › ' --pointer='❯' --info=hidden \
    --header='↑↓ wybór    Enter uruchom    Esc wyjdź' \
    --color='border:#718297,label:#A9BDD1,prompt:#A9BDD1,header:#969DA8,pointer:#A3BEA1,fg+:#E4E7EB,bg+:#292D33,hl:#D8BA8C,hl+:#D8BA8C') || {
      status=$?
      [[ $status == 130 || $status == 1 ]] && exit 0
      exit "$status"
    }

  target=${selection%% *}
  case "$target" in
    config) bash scripts/config.sh; continue ;;
    doctor|changes|generations|size|check-all|mac-build|linux-build|diff) ;;
    mac|mac-rollback|test|update|noctalia-export|fmt|update-flake|clean)
      printf 'Uruchomić make %s? [t/N] ' "$target"
      read -r answer || exit 0
      [[ $answer == [tTyY] ]] || continue
      ;;
    *) exit 1 ;;
  esac
  printf '\n  ❯ make %s\n\n' "$target"
  "$make_bin" "$target" || printf '\n  ✗ Polecenie zakończyło się błędem.\n'
  printf '\n  Enter — menu    q — wyjście  '
  read -r answer || exit 0
  [[ $answer != q ]] || exit 0
done
