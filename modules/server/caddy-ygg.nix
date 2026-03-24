{
  config,
  lib,
  ...
}:

let
  cfg = config.roles.yggdrasil-dns;
  yggAddr = config.roles.yggdrasil.address;
in
{
  config = lib.mkIf (cfg && config.roles.server) {
    services.caddy = {
      # HTTP-only for Yggdrasil (encryption at network layer)
      # Use http:// prefix to disable automatic HTTPS
      virtualHosts."http://transmission.ygg".extraConfig = ''
        bind ${yggAddr}
        import common
        reverse_proxy http://127.0.0.1:9091
      '';

      virtualHosts."http://navidrome.ygg".extraConfig = ''
        bind ${yggAddr}
        import common
        reverse_proxy http://127.0.0.1:4533
      '';

      virtualHosts."http://jellyfin.ygg".extraConfig = ''
        bind ${yggAddr}
        import common
        reverse_proxy http://127.0.0.1:8096 {
          header_up X-Real-IP {remote_host}
          header_up X-Forwarded-For {remote_host}
          header_up X-Forwarded-Proto {scheme}
        }
      '';

      virtualHosts."http://matrix.ygg".extraConfig = ''
        bind ${yggAddr}
        import common

        handle /.well-known/matrix/server {
          header Content-Type application/json
          respond `{"m.server": "matrix.ygg:80"}`
        }

        handle /.well-known/matrix/client {
          header Content-Type application/json
          header Access-Control-Allow-Origin *
          respond `{"m.homeserver": {"base_url": "http://matrix.ygg"}}`
        }

        reverse_proxy /_matrix/* http://127.0.0.1:6167 {
          header_up X-Real-IP {remote_host}
        }
      '';

      virtualHosts."http://tuwunel.ygg".extraConfig = ''
        bind ${yggAddr}
        import common

        handle /.well-known/matrix/server {
          header Content-Type application/json
          respond `{"m.server": "tuwunel.ygg:80"}`
        }

        reverse_proxy http://127.0.0.1:6168 {
          header_up X-Real-IP {remote_host}
        }
      '';

      virtualHosts."http://livekit.ygg".extraConfig = ''
        bind ${yggAddr}
        handle_path /livekit/jwt/* {
          reverse_proxy http://127.0.0.1:8080
        }
        reverse_proxy http://127.0.0.1:7880
      '';

      virtualHosts."http://cache.ygg".extraConfig = ''
        bind ${yggAddr}
        import common
        reverse_proxy http://127.0.0.1:5000
      '';

      virtualHosts."http://grafana.ygg".extraConfig = ''
        bind ${yggAddr}
        import common
        reverse_proxy http://127.0.0.1:3000
      '';

      virtualHosts."http://files.ygg".extraConfig = ''
        bind ${yggAddr}
        import common
        root * /srv/files
        file_server browse
      '';

      virtualHosts."http://adguard.ygg".extraConfig = lib.mkIf config.roles.adguardhome ''
        bind ${yggAddr}
        import common
        reverse_proxy http://127.0.0.1:3380
      '';

      virtualHosts."http://heimdall.ygg".extraConfig = ''
        bind ${yggAddr}
        respond "heimdall @ {remote_host}" 200
      '';
    };
  };
}
