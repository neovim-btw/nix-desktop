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
  };
}
