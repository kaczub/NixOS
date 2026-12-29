{...}: {
  system.defaults = {
    dock = {
      show-recents = false;
      wvous-tl-corner = 2; # lewy górny róg: Mission Control
    };

    finder = {
      AppleShowAllExtensions = true;
      FXPreferredViewStyle = "Nlsv";
      _FXSortFoldersFirst = true;
      FXDefaultSearchScope = "SCcf";
      QuitMenuItem = true;
    };

    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      AppleInterfaceStyleSwitchesAutomatically = false;
      ApplePressAndHoldEnabled = false;
      InitialKeyRepeat = 15;
      KeyRepeat = 2;
      AppleICUForce24HourTime = true;

      # Wyłącz "inteligentne" zamiany tekstu (kod, terminal, ścieżki).
      NSAutomaticCapitalizationEnabled = false;
      NSAutomaticDashSubstitutionEnabled = false;
      NSAutomaticPeriodSubstitutionEnabled = false;
      NSAutomaticQuoteSubstitutionEnabled = false;
      NSAutomaticSpellingCorrectionEnabled = false;
      NSAutomaticInlinePredictionEnabled = false;
    };

    screencapture.target = "clipboard";

    screensaver.askForPassword = true;

    CustomUserPreferences.NSGlobalDomain.AppleActionOnDoubleClick = "Maximize";
  };

  system.keyboard = {
    enableKeyMapping = true;
    remapCapsLockToEscape = true;
  };

  # Poza Nixem (brak stabilnego klucza / wymaga parowania):
  #   - Apple Watch unlock: System Settings > Login Password / Touch ID & Password
  #   - Control Center: kolejność, rozmiary i "Show When Active" — macOS 27
  #     trzyma to w binarnych blobach (BentoBoxCustomizationState,
  #     bentoboxes.*.plist), więc ustawia się ręcznie.
}
