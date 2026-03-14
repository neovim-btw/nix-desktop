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

    allModules = [
      # Core
      ./modules/core/boot.nix
      ./modules/core/kernel.nix
      ./modules/core/containers.nix
      ./modules/core/networking.nix
      ./modules/core/nix.nix
      ./modules/core/sops.nix
      ./modules/core/timedate.nix
      ./modules/core/tty.nix
      ./modules/core/user.nix

      # CLI
      ./modules/cli/git.nix
      ./modules/cli/nixvim.nix
      ./modules/cli/packages.nix
      ./modules/cli/ssh.nix
      ./modules/cli/zsh.nix

      # Desktop
      ./modules/desktop/audio.nix
      ./modules/desktop/foot.nix
      ./modules/desktop/fonts.nix
      ./modules/desktop/kodi.nix
      ./modules/desktop/mpv.nix
      ./modules/desktop/qutebrowser.nix
      ./modules/desktop/sway.nix
      ./modules/desktop/usb.nix

      # Gaming
      ./modules/gaming/gaming.nix

      # Server
      ./modules/server/minecraft-server.nix
      ./modules/server/cache-builder.nix
      ./modules/server/caddy.nix
      ./modules/server/conduit.nix
      ./modules/server/coturn.nix
      ./modules/server/harmonia.nix
      ./modules/server/jellyfin.nix
      ./modules/server/monitoring.nix
      ./modules/server/navidrome.nix
      ./modules/server/transmission.nix

      # Work
      ./modules/work/openvpn-work.nix
      ./modules/work/work.nix

      # Roles
      ./modules/roles

      # Flake modules
      sops-nix.nixosModules.sops
      home-manager.nixosModules.home-manager
      {
        nixpkgs.config.allowUnfree = true;
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.extraSpecialArgs = { inherit nixvim theme username; };
      }
    ];

    mkSystem = hostPath: nixpkgs.lib.nixosSystem {
      inherit system;
      modules = allModules ++ [ hostPath ];
      specialArgs = { inherit nixvim theme username nixos-hardware; };
    };
  in {
    nixosConfigurations.desktop = mkSystem ./hosts/desktop;
    nixosConfigurations.laptop = mkSystem ./hosts/laptop;
    nixosConfigurations.server = mkSystem ./hosts/server;
  };
}
