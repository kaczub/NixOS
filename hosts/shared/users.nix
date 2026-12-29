{
  pkgs,
  profile,
  ...
}: {
  # Konto użytkownika.
  users.users.${profile.username} = {
    isNormalUser = true;
    description = profile.fullName;
    shell = pkgs.fish;
    extraGroups = ["networkmanager" "wheel" "input"];
  };

  # Narzędzia deweloperskie dostępne systemowo.
  environment.systemPackages = with pkgs; [
    # Podstawowe narzędzia i budowanie
    curl
    wget
    gnumake

    # Formatowanie i serwer języka dla Nixa
    alejandra
    nixd
  ];
}
