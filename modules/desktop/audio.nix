{ config, lib, ... }:

let
  cfg = config.roles.desktop;
in
{
  config = lib.mkIf cfg {
    security.rtkit.enable = true;
    hardware.bluetooth.enable = true;

    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
  };
}
