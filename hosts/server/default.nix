{ config, pkgs, lib, nixos-hardware, ... }:

{
  imports = [
    nixos-hardware.nixosModules.common-cpu-amd
    nixos-hardware.nixosModules.common-pc-ssd
    ./hardware.nix
  ];

  networking.hostName = "heimdall";

  roles = {
    server = true;
    mediaServer = true;
    matrix = true;
    matrixTuwunel = true;
    nixCache = true;
    adguardhome = true;
    yggdrasil = {
      enable = true;
      address = "201:bd8:eb57:712a:da7a:5ccb:66c2:f7a";
    };
    yggdrasil-dns = true;
  };

  boot.kernelPackages = lib.mkForce pkgs.linuxPackages;
  boot.plymouth.enable = lib.mkForce false;
  networking.wireless.iwd.enable = lib.mkForce false;
  programs.ssh.startAgent = lib.mkForce false;

  systemd.network.networks."20-wlan".enable = false;
  systemd.network.networks."10-wired" = lib.mkForce {
    matchConfig.Name = "en*";
    networkConfig = {
      Address = "192.168.1.167/24";
      Gateway = "192.168.1.1";
      DNS = "9.9.9.9";
    };
  };

  users.groups.media = {};
  users.users.jellyfin.extraGroups = [ "media" ];
  users.users.navidrome.extraGroups = [ "media" ];
  users.users.transmission.extraGroups = [ "media" ];

  systemd.tmpfiles.rules = [
    "d /media 0755 root root -"
    "d /media/films 0775 root media -"
    "d /media/music 0775 root media -"
    "d /media/downloads 0775 root media -"
  ];

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      UseDns = false;
      AllowUsers = [ "npilosov" ];
    };
  };

  services.sshguard = {
    enable = true;
    services = [ "sshd" ];
    attack_threshold = 10;
    blocktime = 3600;
  };
  security.doas.enable = true;
}
