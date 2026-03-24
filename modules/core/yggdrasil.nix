{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.roles.yggdrasil;
in
{
  options.roles.yggdrasil = {
    enable = lib.mkEnableOption "Yggdrasil mesh network";

    address = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      example = "200:abcd:1234:5678:90ab:cdef:1234:5678";
      description = ''
        This host's Yggdrasil IPv6 address.
        Run `yggdrasilctl getSelf` after first boot to get it.
        Used by other hosts for DNS/routing.
      '';
    };

    peers = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [
        "tls://ygg.mkg20001.io:443"
        "tls://fi1.servers.devices.cwinfo.net:61995"
        "tls://de-fsn-1.peer.v4.yggdrasil.chaz6.com:6696"
        "tls://ygg.loskiq.dev:17314"
        "tls://ygg-msk-1.averyan.ru:8362"
      ];
      description = "Public Yggdrasil peers to connect to";
    };

    dnsServer = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      example = "201:bd8:eb57:712a:da7a:5ccb:66c2:f7a";
      description = ''
        Yggdrasil DNS server address for resolving .ygg domains.
        Set this on clients to the server's Yggdrasil address.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    services.yggdrasil = {
      enable = true;
      persistentKeys = true;
      settings = {
        Peers = cfg.peers;
        Listen = [ ];
        NodeInfo = { };
        IfName = "ygg0";
      };
    };

    systemd.services.yggdrasil = {
      wants = [ "network-online.target" ];
      after = [ "network-online.target" ];
    };

    environment.systemPackages = [ pkgs.yggdrasil ];

    systemd.services.yggdrasil-dns = lib.mkIf (cfg.dnsServer != null) {
      description = "Configure DNS routing for .ygg domains";
      wantedBy = [ "multi-user.target" ];
      after = [ "yggdrasil.service" "systemd-resolved.service" ];
      wants = [ "yggdrasil.service" ];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
      };
      script = ''
        for i in $(seq 1 30); do
          if ${pkgs.iproute2}/bin/ip link show ygg0 &>/dev/null; then
            break
          fi
          sleep 1
        done
        ${pkgs.systemd}/bin/resolvectl dns ygg0 ${cfg.dnsServer}
        ${pkgs.systemd}/bin/resolvectl domain ygg0 "~ygg"
      '';
    };
  };
}
