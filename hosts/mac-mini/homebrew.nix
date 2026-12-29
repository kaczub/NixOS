{...}: {
  homebrew = {
    enable = true;
    enableFishIntegration = true;

    # Pakiety zainstalowane ręcznie pozostają po aktywacji.
    onActivation = {
      cleanup = "none";
      autoUpdate = false;
      upgrade = false;
    };

    brews = [
      "f3"
      "gh"
      "mpv"
      "nicotine-plus"
      "nmap"
      "node"
      "uv"
    ];

    casks = [
      # WWW i komunikacja
      "brave-browser"
      "discord"
      "google-chrome"
      "whatsapp"

      # Multimedia i notatki
      "handbrake-app"
      "obs"
      "obsidian"

      # Programowanie
      "android-platform-tools"
      "chatgpt"
      "codex"
      "ghostty"
      "opencode-desktop"
      "visual-studio-code"

      # Pliki i narzędzia systemowe
      "appcleaner"
      "betterdisplay"
      "keka"
      "localsend"
      "macusb"
      "openmtp"
      "sanesidebuttons"

      # Hasła i prywatność
      "bitwarden"
      "protonvpn"

      # Gry
      "lunar-client"
      "prismlauncher"
      "steam"
    ];

    masApps = {
      Amphetamine = 937984704;
      "uBlock Origin Lite" = 6745342698;
    };
  };
}
