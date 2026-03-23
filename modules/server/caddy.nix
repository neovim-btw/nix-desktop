{ config, lib, ... }:

let
  cfg = config.roles.server;
in
{
  config = lib.mkIf cfg {
    services.caddy = {
      enable = true;
      extraConfig = ''
        (common) {
          encode zstd gzip
        }
      '';
      virtualHosts."transmission.nestor.dns.navy".extraConfig = ''
        import common
        reverse_proxy http://127.0.0.1:9091
      '';
      virtualHosts."navidrome.nestor.dns.navy".extraConfig = ''
        import common
        reverse_proxy http://127.0.0.1:4533
      '';
      virtualHosts."jellyfin.nestor.dns.navy".extraConfig = ''
        import common
        reverse_proxy http://127.0.0.1:8096 {
          header_up X-Real-IP {remote_host}
          header_up X-Forwarded-For {remote_host}
          header_up X-Forwarded-Proto {scheme}
        }
      '';
      virtualHosts."matrix.nestor.dns.navy".extraConfig = ''
        import common

        handle /.well-known/matrix/server {
          header Content-Type application/json
          respond `{"m.server": "matrix.nestor.dns.navy:443"}`
        }

        handle /.well-known/matrix/client {
          header Content-Type application/json
          header Access-Control-Allow-Origin *
          respond `{"m.homeserver": {"base_url": "https://matrix.nestor.dns.navy"}}`
        }

        reverse_proxy /_matrix/* http://127.0.0.1:6167 {
          header_up X-Real-IP {remote_host}
        }
      '';
      virtualHosts."tuwunel.nestor.dns.navy".extraConfig = ''
        import common

        handle /.well-known/matrix/server {
          header Content-Type application/json
          respond `{"m.server": "tuwunel.nestor.dns.navy:443"}`
        }

        reverse_proxy http://127.0.0.1:6168 {
          header_up X-Real-IP {remote_host}
        }
      '';
      virtualHosts."livekit.nestor.dns.navy".extraConfig = ''
        handle_path /livekit/jwt/* {
          reverse_proxy http://127.0.0.1:8080
        }

        reverse_proxy http://127.0.0.1:7880
      '';
      virtualHosts."cache.nestor.dns.navy".extraConfig = ''
        import common
        reverse_proxy http://127.0.0.1:5000
      '';
      virtualHosts."grafana.nestor.dns.navy".extraConfig = ''
        import common
        reverse_proxy http://127.0.0.1:3000
      '';
      virtualHosts."files.nestor.dns.navy".extraConfig = ''
        import common
        root * /srv/files
        file_server browse
      '';
      virtualHosts."adguard.nestor.dns.navy".extraConfig = lib.mkIf config.roles.adguardhome ''
        import common
        reverse_proxy http://127.0.0.1:3380
      '';
      virtualHosts."dns.nestor.dns.navy".extraConfig = lib.mkIf config.roles.adguardhome ''
        reverse_proxy /dns-query http://127.0.0.1:3380
      '';
    };

    systemd.tmpfiles.rules = [
      "d /srv/files 0755 npilosov users -"
      "L+ /srv/files/films - - - - /media/films"
      "L+ /srv/files/music - - - - /media/music"
      "L+ /srv/files/downloads - - - - /media/downloads"
    ];
  };
}
