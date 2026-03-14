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
  };
}
