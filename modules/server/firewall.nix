{ config, lib, ... }:

let
  cfg = config.roles.server;
in
{
  config = lib.mkIf cfg {
    networking.firewall = {
      allowedTCPPorts = [
        22
        80
        443
        9091 # Transmission RPC
        25565
        3478
        5349
        7880
        7881
      ] ++ lib.optionals config.roles.adguardhome [ 53 853 ];
      allowedUDPPorts = [
        3478
        5349
        7882
      ] ++ lib.optionals config.roles.adguardhome [ 53 853 ];
      allowedUDPPortRanges = [
        { from = 49152; to = 49262; }
        { from = 50000; to = 51000; }
      ];
    };
  };
}
