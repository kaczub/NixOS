{pkgs, ...}: {
  nixpkgs.config.allowUnfree = true;

  # Rozruch i jądro
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 4;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Sieć
  networking.networkmanager.enable = true;
  services.tailscale.enable = true;

  # Wsparcie dla gotowych binariów, np. serwera VS Code Remote-SSH.
  programs.nix-ld.enable = true;

  # Powłoka logowania ustawiona w users.nix.
  programs.fish.enable = true;

  # Czyszczenie generacji i optymalizacja magazynu Nixa
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  nix.settings.auto-optimise-store = true;
}
