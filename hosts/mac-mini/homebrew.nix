{...}: {
  homebrew = {
    enable = true;
    enableFishIntegration = true;

    # Nie usuwamy pakietów spoza listy. Po skompletowaniu listy można
    # zmienić na "check" (bezpieczniejsze niż "zap").
    onActivation = {
      cleanup = "none";
      autoUpdate = false;
      upgrade = false;
    };

    # Formuły Homebrew dla Maca.
    brews = [
      "f3"
      "gh"
      "mpv"
      "nicotine-plus"
      "nmap"
      "node"
      "uv"
    ];

    # Aplikacje macOS oraz pakiety dystrybuowane jako caski.
    casks = [
      "android-platform-tools"
      "appcleaner"
      "betterdisplay"
      "bitwarden"
      "brave-browser"
      "chatgpt"
      "codex" # Codex CLI
      "discord"
      "ghostty"
      "google-chrome"
      "handbrake-app"
      "keka"
      "localsend"
      "lunar-client"
      "macusb"
      "obs"
      "obsidian"
      "opencode-desktop"
      "openmtp"
      "prismlauncher"
      "protonvpn"
      "sanesidebuttons"
      "steam"
      "visual-studio-code"
      "whatsapp"
    ];

    masApps = {
      Amphetamine = 937984704;
      "uBlock Origin Lite" = 6745342698;
    };
  };
}
