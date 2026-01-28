{ config, pkgs, lib, ... }:
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./work.nix
      ./gaming.nix
      ./minecraft-server.nix
    ];
  #system.nixos-init.enable = true;
  #system.etc.overlay.enable = true;
  #services.userborn.enable = true;
  #boot.initrd.systemd.enable = true;
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.extraModulePackages = with config.boot.kernelPackages; [ amneziawg ];
  
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Moscow";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
   LC_ALL = "en_US.UTF-8";
  };
  hardware.graphics.enable = true;
  zramSwap.enable = true;
  fonts.fontconfig = {
      allowBitmaps = true;
      useEmbeddedBitmaps = true;
    };
 programs.zsh.enable = true;
 programs.sway.enable = true;
 services.displayManager.ly.enable = true;
 services.xserver.xkb = {
  layout = "us,ru";
  };
  security.sudo.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  users.users.npilosov = {
    isNormalUser = true;
    description = "npilosov";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.zsh;
    hashedPassword = "$6$9G6EMinq94/YJUr6$/Epb34W0sFhMotQvnPNNu2Etg7kIi3SMUmZ.YHE9XlOxz1Uoukgm0Bo3FJyMbBjqCoa4sDfoZl7YAFcVndEwI/";
    };
    
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    auto-optimise-store = true;
    experimental-features = [ "nix-command" "flakes" ];
  };
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than-7d";
  };
  system.autoUpgrade.enable = true;
  virtualisation.podman.enable = true;
  environment.systemPackages = with pkgs; [
  ];
  hardware.bluetooth.enable = true;
  system.stateVersion = "25.05";
}
