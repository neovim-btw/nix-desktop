{ config, lib, ... }:

let
  cfg = config.roles.mediaServer;
in
{
  config = lib.mkIf cfg {
    services.jellyfin.enable = true;
    hardware.graphics.enable = true;
    users.users.jellyfin.extraGroups = [ "video" "render" "media" ];
  };
}
