{ config, lib, ... }:

let
  cfg = config.roles.adguardhome;
in
{
  config = lib.mkIf cfg {
    services.adguardhome = {
      enable = true;
      openFirewall = true;
      mutableSettings = false;

      settings = {
        http = {
          address = "127.0.0.1:3380";
        };

        dns = {
          bind_hosts = [ "0.0.0.0" ];
          port = 53;

          upstream_dns = [
            "tls://dns.quad9.net"
            "tls://dns.quad9.net:853"
            "https://dns.quad9.net/dns-query"
          ];

          bootstrap_dns = [
            "9.9.9.9"
            "149.112.112.112"
          ];

          enable_dnssec = true;
          use_http3_upstreams = true;
          anonymize_client_ip = false;
        };

        # TLS handled by Caddy for DoH
        # DoT (port 853) requires certs - can add later via security.acme
        tls.enabled = false;

        filters = [
          {
            enabled = true;
            url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_1.txt";
            name = "AdGuard DNS filter";
            id = 1;
          }
          {
            enabled = true;
            url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_2.txt";
            name = "AdAway Default Blocklist";
            id = 2;
          }
          {
            enabled = true;
            url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
            name = "StevenBlack";
            id = 3;
          }
          {
            enabled = true;
            url = "https://v.firebog.net/hosts/Easyprivacy.txt";
            name = "EasyPrivacy";
            id = 4;
          }
        ];

        filtering = {
          protection_enabled = true;
          filtering_enabled = true;
          safe_search.enabled = false;
        };

        user_rules = [];
      };
    };

    services.caddy.virtualHosts."adguard.nestor.dns.navy".extraConfig = ''
      import common
      reverse_proxy http://127.0.0.1:3380
    '';

    # DoH endpoint - Caddy terminates TLS, proxies to AdGuard Home
    services.caddy.virtualHosts."dns.nestor.dns.navy".extraConfig = ''
      reverse_proxy /dns-query http://127.0.0.1:3380
    '';
  };
}
