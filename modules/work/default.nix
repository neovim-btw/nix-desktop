{ lib, ... }:
{
  options.roles.workstation = lib.mkEnableOption "workstation tools (dev tools, direnv, work packages)";

  imports = [
    ./openvpn-work.nix
    ./work.nix
  ];
}
