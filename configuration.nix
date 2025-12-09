{ config, pkgs, lib, ... }:
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      <home-manager/nixos>
    ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.extraModulePackages = with config.boot.kernelPackages; [
  amneziawg
    ];
  networking.hostName = "nixos";
  networking.networkmanager = {
  enable = true;
  plugins = with pkgs; [
    networkmanager-openvpn
    ];
  };
  time.timeZone = "Europe/Moscow";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
   LC_ALL = "en_US.UTF-8";
  };
  hardware.graphics.enable = true;
  services.gnome.gcr-ssh-agent.enable = false;
  programs.ssh.startAgent = true;
  zramSwap.enable = true;
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  services.gnome.core-apps.enable = false;
  services.gnome.core-developer-tools.enable = false;
  environment.gnome.excludePackages = with pkgs; [ gnome-tour gnome-user-docs ];
  services.flatpak.enable = true;
  systemd.services.flatpak-repo = {
    wantedBy = [ "multi-user.target" ];
    path = [ pkgs.flatpak ];
    script = ''
      flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
    '';
  };
 services.xserver.xkb = {
  layout = "us,ru";
  };
  security.doas = {
  enable = true;
  extraRules = [{
    groups = [ "wheel" ];
    noPass = false;
    keepEnv = true;
  }];
};
  security.sudo.enable = false;
  programs = {
    sway.enable = true;
    niri.enable = true;
    foot.enable = true;
    zsh.enable = true;
    };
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
    };
  home-manager.users.npilosov = import "/home/npilosov/.config/home-manager/home.nix";
  nixpkgs.config.allowUnfree = true;
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than-7d";
  };
  system.autoUpgrade = {
    enable = true;
    flags = [
    "-L" # print build logs
  ];
    dates = "02:00";
    randomizedDelaySec = "45min";
  };
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };
  programs.nix-ld.enable = true;
  environment.systemPackages = with pkgs; [
  git
  ];
  security.pki.certificates = [
    (builtins.readFile /tmp/rutube.crt)
  ];
  system.stateVersion = "25.05";
}

