{ config, lib, ... }:

let
  cfg = config.roles.matrix;
in
{
  config = lib.mkIf cfg {
    sops.secrets.turn-secret = {
      owner = "turnserver";
      group = "turnserver";
    };

    services.coturn = {
      enable = true;
      realm = "matrix.nestor.dns.navy";
      use-auth-secret = true;
      static-auth-secret-file = config.sops.secrets.turn-secret.path;
      no-cli = true;
      no-tcp-relay = true;
      min-port = 49152;
      max-port = 49262;
      extraConfig = ''
        denied-peer-ip=10.0.0.0-10.255.255.255
        denied-peer-ip=192.168.0.0-192.168.255.255
        denied-peer-ip=172.16.0.0-172.31.255.255
        denied-peer-ip=0.0.0.0-0.255.255.255
        denied-peer-ip=100.64.0.0-100.127.255.255
        denied-peer-ip=127.0.0.0-127.255.255.255
        denied-peer-ip=169.254.0.0-169.254.255.255
        denied-peer-ip=192.0.0.0-192.0.0.255
        denied-peer-ip=192.0.2.0-192.0.2.255
        denied-peer-ip=192.88.99.0-192.88.99.255
        denied-peer-ip=198.18.0.0-198.19.255.255
        denied-peer-ip=198.51.100.0-198.51.100.255
        denied-peer-ip=203.0.113.0-203.0.113.255
        denied-peer-ip=240.0.0.0-255.255.255.255
      '';
    };

    networking.firewall = {
      allowedTCPPorts = [ 3478 5349 ];
      allowedUDPPorts = [ 3478 5349 ];
      allowedUDPPortRanges = [{ from = 49152; to = 49262; }];
    };
  };
}
