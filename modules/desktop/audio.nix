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
      extraConfig.pipewire."10-low-latency"."context.properties" = {
        "default.clock.quantum" = 256;
        "default.clock.min-quantum" = 256;
        "default.clock.max-quantum" = 256;
      };
    };
  };
}
