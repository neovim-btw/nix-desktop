{ config, lib, ... }:

let
  cfg = config.roles.matrix;
in
{
  config = lib.mkIf cfg {
    sops.secrets.matrix-registration-token = {};

    sops.templates."conduit.toml" = {
      content = ''
        [global]
        server_name = "matrix.nestor.dns.navy"
        port = 6167
        address = "127.0.0.1"
        database_path = "/var/lib/matrix-conduit"
        database_backend = "rocksdb"
        allow_registration = true
        registration_token = "${config.sops.placeholder.matrix-registration-token}"
        allow_federation = true
        trusted_servers = ["matrix.org"]

        turn_uris = ["turn:matrix.nestor.dns.navy:3478?transport=udp", "turn:matrix.nestor.dns.navy:3478?transport=tcp"]
        turn_secret = "${config.sops.placeholder.turn-secret}"
        turn_ttl = 86400
      '';
      mode = "0444";
    };

    services.matrix-conduit = {
      enable = true;
      settings.global = {
        server_name = "matrix.nestor.dns.navy";
      };
    };

    systemd.services.conduit.serviceConfig.Environment = [
      "CONDUIT_CONFIG=${config.sops.templates."conduit.toml".path}"
    ];
  };
}
