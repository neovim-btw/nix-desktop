{ config, lib, ... }:

let
  cfg = config.roles.mediaServer;
in
{
  config = lib.mkIf cfg {
    services.jellyfin.enable = true;
    hardware.graphics.enable = true;
    users.users.jellyfin.extraGroups = [ "video" "render" "media" ];

    systemd.services.jellyfin.environment = {
      HTTP_PROXY = "http://jellyfin:5566@my-vpn2-server.isgood.host:8888";
      HTTPS_PROXY = "http://jellyfin:5566@my-vpn2-server.isgood.host:8888";
    };
  };
}
