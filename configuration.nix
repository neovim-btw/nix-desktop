{ config, pkgs, lib, ... }:
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./openvpn-work.nix
      ./disks.nix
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
  networking.networkmanager.enable = false;
  networking.useNetworkd = true;
  systemd.network.enable = true;
  systemd.network.wait-online.enable = true;
  services.resolved.enable = true;
  services.resolved.extraConfig = ''
  DNS = 9.9.9.9
  '';
  networking.wireless.enable = false;
  networking.wireless.iwd.enable = true;
  networking.wireless.iwd.settings = {
    General = {
      Country = "RU";
    };
  };
  systemd.network.networks."10-wired" = {
    matchConfig.Name = "enp5s0";
    networkConfig.DHCP = "ipv4";
  };
  systemd.network.networks."20-wlan" = {
    matchConfig.Name = "wlan0";
    networkConfig.DHCP = "ipv4";
  };
  environment.etc."iwd/Home2_5.psk".text = ''
    [Security]
    Passphrase=Qazxsw1020
  '';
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
  programs.sway.enable = true;
  services.displayManager.ly.enable = true;
  services.seatd.enable = true;
  services.udisks2.enable = true;
  services.dbus.implementation = "broker";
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
    extraGroups = [ "networkmanager" "wheel" "adbusers" "seat" ];
    hashedPassword = "$6$9G6EMinq94/YJUr6$/Epb34W0sFhMotQvnPNNu2Etg7kIi3SMUmZ.YHE9XlOxz1Uoukgm0Bo3FJyMbBjqCoa4sDfoZl7YAFcVndEwI/";
    };
  programs.bash.completion.enable = true;   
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
  environment.sessionVariables = {
    ENABLE_VKBASALT = "1";
    WLR_LIBSEAT_BACKEND = "seatd";
  };
  hardware.bluetooth.enable = true;
  system.stateVersion = "25.05";
}
