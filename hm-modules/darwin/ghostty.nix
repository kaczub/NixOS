{...}: {
  programs.ghostty = {
    enable = true;
    # Ghostty instaluje Homebrew (hosts/mac-mini/homebrew.nix).
    package = null;
    enableFishIntegration = true;

    settings = {
      # JetBrainsMono Nerd Font uzupełnia ikony w prompcie.
      font-family = [
        "SF Mono"
        "JetBrainsMono Nerd Font"
      ];
      font-size = 13;
      font-thicken = true;

      # Wygląd okna
      background-opacity = 0.90;
      background-blur = true;
      macos-titlebar-style = "transparent";
      window-padding-x = 16;
      window-padding-y = 14;
      window-padding-balance = true;

      # Paleta kolorów
      background = "#1f2428";
      foreground = "#d1d5da";
      selection-background = "#244262";
      selection-foreground = "#d1d5da";
      cursor-color = "#d1d5da";
      cursor-text = "#1f2428";
      palette = [
        "0=#586069"
        "1=#ea4a5a"
        "2=#34d058"
        "3=#ffea7f"
        "4=#2188ff"
        "5=#b392f0"
        "6=#39c5cf"
        "7=#d1d5da"
        "8=#959da5"
        "9=#f97583"
        "10=#85e89d"
        "11=#ffea7f"
        "12=#79b8ff"
        "13=#b392f0"
        "14=#56d4dd"
        "15=#fafbfc"
      ];

      # Klawiatura, kursor i schowek
      macos-option-as-alt = "left";
      cursor-style = "block";
      cursor-style-blink = false;
      copy-on-select = "clipboard";
      mouse-hide-while-typing = true;
    };
  };
}
