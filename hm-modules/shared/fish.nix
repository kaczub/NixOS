{pkgs, ...}: {
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting
      set -g hydro_color_pwd A9BDD1
      set -g hydro_color_git A3BEA1
      set -g hydro_color_duration D8BA8C
      set -g hydro_color_error DA9090
      set -g hydro_color_prompt E4E7EB
      set -g hydro_symbol_prompt ❯
    '';

    shellAbbrs = {
      l = "eza --icons";
      ll = "eza -lah --icons --group-directories-first";
      lt = "eza --tree --level=2 --icons";

      gs = "git status";
      gd = "git diff";
      gl = "git log --oneline --graph --decorate";
      lg = "lazygit";

      ff = "fastfetch";
      bt = "btop";
      v = "nvim";

      nf = "nix flake";
      nd = "nix develop";
      ns = "nix shell";
      nc = "nix flake check --no-build";
    };

    # Fisher nie jest potrzebny — pluginami zarządza Home Manager.
    plugins = [
      {
        name = "hydro";
        src = pkgs.fishPlugins.hydro.src;
      }
      {
        name = "fzf-fish";
        src = pkgs.fishPlugins.fzf-fish.src;
      }
      {
        name = "autopair";
        src = pkgs.fishPlugins.autopair.src;
      }
      {
        name = "done";
        src = pkgs.fishPlugins.done.src;
      }
    ];
  };

  programs.zoxide.enable = true;

  # fzf.fish sam ustawia keybindings; wbudowana integracja HM dublowałaby je.
  programs.fzf = {
    enable = true;
    enableFishIntegration = false;
  };
}
