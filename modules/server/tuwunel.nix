{ config, lib, ... }:

let
  cfg = config.roles.matrixTuwunel;
in
{
  config = lib.mkIf cfg {
    sops.secrets.tuwunel-registration-token = {
      owner = "tuwunel";
      key = "matrix-registration-token";
    };
    sops.secrets.tuwunel-turn-secret = {
      owner = "tuwunel";
      key = "turn-secret";
    };

    services.matrix-tuwunel = {
      enable = true;
      settings.global = {
        server_name = "tuwunel.nestor.dns.navy";
        port = [ 6168 ];
        address = [ "127.0.0.1" ];
        allow_registration = true;
        allow_federation = true;
        trusted_servers = [];
        login_via_existing_session = false;
        login_via_token = false;
        registration_token_file = config.sops.secrets."tuwunel-registration-token".path;
        turn_secret_file = config.sops.secrets."tuwunel-turn-secret".path;
        turn_uris = [
          "turn:tuwunel.nestor.dns.navy:3478?transport=udp"
          "turn:tuwunel.nestor.dns.navy:3478?transport=tcp"
        ];
        turn_ttl = 86400;
      };
      settings.global.well_known = {
        client = "https://tuwunel.nestor.dns.navy";
        rtc_transports = [{
          type = "livekit";
          livekit_service_url = "https://livekit.nestor.dns.navy/livekit/jwt";
        }];
      };
    };
  };
}
