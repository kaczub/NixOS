{pkgs, ...}: {
  home.packages = with pkgs; [
    # Pliki i wyszukiwanie
    bat
    eza
    fd
    ripgrep

    # Podgląd i archiwa w Yazi
    _7zz
    chafa
    ffmpeg
    jq
    poppler-utils
    resvg

    # Programowanie
    lazygit
    opencode
    rainfrog

    # Terminal i monitorowanie systemu
    btop
    cmatrix
    fastfetch
    glow
    pipes

    # Budowanie i porównywanie generacji Nixa
    nix-output-monitor
    nvd

    # Pobieranie multimediów
    yt-dlp

    # Hasła
    bitwarden-cli
  ];

  programs.yazi = {
    enable = true;
    enableFishIntegration = true;
    shellWrapperName = "y";
  };
}
