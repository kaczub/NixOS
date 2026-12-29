{
  description = "NixOS and nix-darwin configuration flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/3";
  };

  outputs = {
    nixpkgs,
    home-manager,
    disko,
    nix-darwin,
    determinate,
    ...
  }: let
    profile = {
      username = "kamil";
      fullName = "Kamil";
      git = {
        name = "kaczub";
        email = "170130290+kaczub@users.noreply.github.com";
      };
    };

    mkHome = homeModule: {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "bak";
        extraSpecialArgs = {inherit profile;};
        users.${profile.username} = import homeModule;
      };
    };
  in {
    formatter = {
      x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.alejandra;
      aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.alejandra;
    };

    packages.aarch64-darwin.darwin-rebuild = nix-darwin.packages.aarch64-darwin.darwin-rebuild;

    nixosConfigurations = {
      thinkpad = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {inherit profile;};
        modules = [
          disko.nixosModules.disko
          ./hosts/thinkpad/disko.nix
          ./hosts/thinkpad/configuration.nix

          home-manager.nixosModules.home-manager
          (mkHome ./hosts/thinkpad/home.nix)
        ];
      };
    };

    darwinConfigurations."mac-mini" = nix-darwin.lib.darwinSystem {
      specialArgs = {inherit profile;};
      modules = [
        ./hosts/mac-mini/configuration.nix

        # Determinate zarządza Nixem, daemonem i GC. Moduł wyłącza
        # wbudowaną konfigurację `nix.*` z nix-darwin.
        determinate.darwinModules.default

        home-manager.darwinModules.home-manager
        (mkHome ./hosts/mac-mini/home.nix)
      ];
    };
  };
}
