{
  description = "NixOS + Home Manager flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    home-manager.url = "github:nix-community/home-manager/release-25.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nixvim = {
      url = "github:nix-community/nixvim/nixos-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
  };

  outputs = { self, nixpkgs, home-manager, nixvim, sops-nix, nixos-hardware, ... }:
  let
    system = "x86_64-linux";
    username = "npilosov";
    theme = import ./modules/theme.nix;

    mkSystem = hostPath: nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        ./modules
        hostPath
        sops-nix.nixosModules.sops
        home-manager.nixosModules.home-manager
        {
          nixpkgs.config.allowUnfree = true;
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit nixvim theme username; };
        }
      ];
      specialArgs = { inherit nixvim theme username nixos-hardware; };
    };
  in {
    nixosConfigurations.desktop = mkSystem ./hosts/desktop;
    nixosConfigurations.laptop = mkSystem ./hosts/laptop;
    nixosConfigurations.server = mkSystem ./hosts/server;
  };
}
