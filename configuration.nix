{ config, pkgs, lib, username, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./networking.nix
    ./openvpn-work.nix
    ./work.nix
    ./gaming.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.extraModulePackages = with config.boot.kernelPackages; [ amneziawg ];
  boot.kernelParams = [
    "quiet" "splash"
  ];
  boot.consoleLogLevel = 0;

  time.timeZone = "Europe/Moscow";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ALL = "en_US.UTF-8";
  };

  hardware.graphics.enable = true;
  hardware.bluetooth.enable = true;

  zramSwap.enable = true;
  programs.adb.enable = true;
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
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  security.sudo.enable = false;
  security.rtkit.enable = true;

  users.users.${username} = {
    isNormalUser = true;
    description = username;
    extraGroups = [ "networkmanager" "wheel" "adbusers" "seat" ];
    hashedPassword = "$6$9G6EMinq94/YJUr6$/Epb34W0sFhMotQvnPNNu2Etg7kIi3SMUmZ.YHE9XlOxz1Uoukgm0Bo3FJyMbBjqCoa4sDfoZl7YAFcVndEwI/";
    shell = pkgs.zsh;
  };
  programs.zsh.enable = true;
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
  system.autoUpgrade.flake = "path:/home/npilosov/nix-desktop";

  virtualisation.podman.enable = true;

  environment.sessionVariables = {
    ENABLE_VKBASALT = "1";
    WLR_LIBSEAT_BACKEND = "seatd";
  };

  system.stateVersion = "25.05";
}
