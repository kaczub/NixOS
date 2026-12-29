{profile, ...}: {
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };

  programs.git = {
    enable = true;
    settings = {
      user = profile.git;
      init.defaultBranch = "main";
    };
  };
}
