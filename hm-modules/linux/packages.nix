{pkgs, ...}: {
  home.packages = with pkgs; [
    # WWW i komunikacja
    brave-origin
    telegram-desktop
    vesktop

    # Multimedia
    cava
    ncspot
    spotify

    # Dokumenty i obrazy
    libreoffice
    loupe
    papers

    # Terminal i czcionki
    kitty
    nerd-fonts.jetbrains-mono

    # Pliki i narzędzia systemowe
    file
    file-roller
    gnome-calculator
    nautilus
    wl-clipboard

    # Programowanie
    # Odpowiednik android-tools na macOS to cask android-platform-tools.
    android-tools
    opencode-desktop
    vscode

    # Hasła
    bitwarden-desktop

    # Gry
    prismlauncher
  ];
}
