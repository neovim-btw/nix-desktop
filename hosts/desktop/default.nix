{ config, pkgs, lib, nixos-hardware, ... }:

{
  imports = [
    nixos-hardware.nixosModules.common-cpu-amd
    nixos-hardware.nixosModules.common-cpu-amd-pstate
    nixos-hardware.nixosModules.common-gpu-amd
    nixos-hardware.nixosModules.common-pc-ssd
    ./hardware.nix
    ./disks.nix
  ];

  networking.hostName = "thor";

  roles = {
    desktop = true;
    workstation = true;
    gaming = true;
    mediaCenter = true;
    yggdrasil = {
      enable = true;
      dnsServer = "201:bd8:eb57:712a:da7a:5ccb:66c2:f7a";
    };
  };

  # AmneziaWG with geo-routing (Russia direct, rest via VPN)
  services.amneziawg-client = {
    enable = true;
    privateKeySecret = "awg-private-key-desktop";
    bypassIPs = [
      "195.246.246.24"  # ovpn-ft.ruform.ru
      "195.246.249.24"
    ];
  };
}
