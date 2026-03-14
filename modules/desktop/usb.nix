{ config, lib, ... }:

let
  cfg = config.roles.desktop;
in
{
  config = lib.mkIf cfg {
    services.devmon.enable = true;
  };
}
