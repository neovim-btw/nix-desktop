{ config, lib, pkgs, ... }:

let
  cfg = config.roles.matrixTuwunel;
in
{
  config = lib.mkIf cfg {
    sops.secrets.livekit-keys = {
      owner = "livekit";
      group = "livekit";
    };

    services.livekit = {
      enable = true;
      openFirewall = true;
      keyFile = config.sops.secrets.livekit-keys.path;
      settings = {
        port = 7880;
        rtc = {
          tcp_port = 7881;
          udp_port = 7882;
          use_external_ip = true;
        };
        room.auto_create = false;
      };
    };

    networking.firewall = {
      allowedTCPPorts = [ 7880 7881 ];
      allowedUDPPorts = [ 7882 ];
      allowedUDPPortRanges = [
        { from = 50000; to = 51000; }
      ];
    };

    services.lk-jwt-service = {
      enable = true;
      livekitUrl = "wss://livekit.nestor.dns.navy";
      keyFile = config.sops.secrets.livekit-keys.path;
    };

    systemd.services.lk-jwt-service.environment = {
      LIVEKIT_FULL_ACCESS_HOMESERVERS = "tuwunel.nestor.dns.navy";
    };

    users.users.livekit = {
      isSystemUser = true;
      group = "livekit";
    };
    users.groups.livekit = {};
  };
}
