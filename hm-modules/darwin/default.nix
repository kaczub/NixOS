{
  lib,
  pkgs,
  ...
}: let
  dockApps = [
    "/Applications/Safari.app"
    "/Applications/Visual Studio Code.app"
    "/Applications/Adobe Lightroom Classic/Adobe Lightroom Classic.app"
    "/Applications/DaVinci Resolve/DaVinci Resolve.app"
    "/Applications/Ghostty.app"
    "/Applications/Discord.app"
    "/Applications/OpenCode.app"
    "/System/Applications/Music.app"
    "/Applications/RobloxStudio.app"
    "/Applications/ChatGPT.app"
  ];
in {
  imports = [
    ./fastfetch.nix
    ./ghostty.nix
    ./packages.nix
  ];

  # Po instalacji aplikacji pomiń brakujące i odśwież Dock tylko przy zmianie.
  home.activation.syncDock = lib.hm.dag.entryAfter ["writeBoundary"] ''
    run ${pkgs.python3}/bin/python3 ${../../scripts/sync-dock.py} ${lib.escapeShellArgs dockApps}
  '';

  # Ukrywa komunikat „Last login” przy otwieraniu terminala.
  home.file.".hushlogin".text = "";

  # Fish na macOS potrzebuje tych ścieżek, ponieważ nie czyta /etc/profile.
  programs.fish.loginShellInit = ''
    fish_add_path --move /opt/homebrew/bin
    fish_add_path --move /run/current-system/sw/bin
  '';
}
