{
  pkgs,
  profile,
  ...
}: {
  # Lokalizacja i klawiatura
  time.timeZone = "Europe/Warsaw";
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pl_PL.UTF-8";
    LC_IDENTIFICATION = "pl_PL.UTF-8";
    LC_MEASUREMENT = "pl_PL.UTF-8";
    LC_MONETARY = "pl_PL.UTF-8";
    LC_NAME = "pl_PL.UTF-8";
    LC_NUMERIC = "pl_PL.UTF-8";
    LC_PAPER = "pl_PL.UTF-8";
    LC_TELEPHONE = "pl_PL.UTF-8";
    LC_TIME = "pl_PL.UTF-8";
  };

  # Układ zgodny z ustawieniami niri i ekranu logowania.
  console.keyMap = "pl";
  services.xserver.xkb.layout = "pl";

  # Sesja graficzna i ekran logowania
  programs.dconf.enable = true;
  programs.niri.enable = true;

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [profile.username];
    settings = {
      keyboard.layout = "pl";
      cursor.size = 24;
      appearance.hide_logo = true;
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
    };
  };

  # Montowanie dysków, kosz i udziały sieciowe w menedżerze plików.
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  services.printing.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  programs.steam.enable = true;
}
