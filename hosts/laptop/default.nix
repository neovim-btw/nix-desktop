{ config, pkgs, lib, nixos-hardware, ... }:

{
  imports = [
    nixos-hardware.nixosModules.common-cpu-intel
    nixos-hardware.nixosModules.common-pc-laptop
    nixos-hardware.nixosModules.common-pc-laptop-ssd
    ./hardware.nix
  ];

  networking.hostName = "loki";

  roles = {
    desktop = true;
    workstation = true;
    yggdrasil = {
      enable = true;
      dnsServer = "201:bd8:eb57:712a:da7a:5ccb:66c2:f7a";
    };
  };

  # AmneziaWG with geo-routing
  services.amneziawg-client = {
    enable = true;
    privateKeySecret = "awg-private-key-laptop";
    bypassIPs = [
      "195.246.246.24"  # ovpn-ft.ruform.ru
      "195.246.249.24"
    ];
  };
}
