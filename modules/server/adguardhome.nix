{ config, lib, ... }:

let
  cfg = config.roles.adguardhome;
in
{
  config = lib.mkIf cfg {
    # ACME cert for DoT - use Caddy's internal ACME
    # Caddy automatically gets certs; copy them for AdGuard Home
    systemd.services.adguardhome-cert-setup = {
      description = "Setup AdGuard Home TLS certificates from Caddy";
      wantedBy = [ "adguardhome.service" ];
      before = [ "adguardhome.service" ];
      after = [ "caddy.service" ];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
      };
      script = ''
        mkdir -p /var/lib/adguardhome-certs
        CADDY_CERT_DIR="/var/lib/caddy/.local/share/caddy/certificates/acme-v02.api.letsencrypt.org-directory/dns.nestor.dns.navy"
        if [ -d "$CADDY_CERT_DIR" ]; then
          cp "$CADDY_CERT_DIR/dns.nestor.dns.navy.crt" /var/lib/adguardhome-certs/fullchain.pem
          cp "$CADDY_CERT_DIR/dns.nestor.dns.navy.key" /var/lib/adguardhome-certs/key.pem
          chmod 644 /var/lib/adguardhome-certs/*.pem
        fi
      '';
    };

    services.adguardhome = {
      enable = true;
      openFirewall = true;
      mutableSettings = false;
      host = "127.0.0.1";
      port = 3380;

      settings = {

        dns = {
          bind_hosts = [ "192.168.1.167" ];
          port = 53;

          upstream_dns = [
            "tls://dns.quad9.net"
            "https://dns.quad9.net/dns-query"
            "tls://1.1.1.1"  # Cloudflare
            "tls://8.8.8.8"  # Google
          ];

          bootstrap_dns = [
            "9.9.9.9"
            "149.112.112.112"
          ];

          enable_dnssec = true;
          use_http3_upstreams = true;
          anonymize_client_ip = false;
        };

        tls = {
          enabled = true;
          server_name = "dns.nestor.dns.navy";
          port_https = 0; # DoH handled by Caddy
          port_dns_over_tls = 853;
          port_dns_over_quic = 853;
          certificate_path = "/var/lib/adguardhome-certs/fullchain.pem";
          private_key_path = "/var/lib/adguardhome-certs/key.pem";
        };

        filters = [
          # Ads
          {
            enabled = true;
            url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_1.txt";
            name = "AdGuard DNS filter";
            id = 1;
          }
          {
            enabled = true;
            url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_2.txt";
            name = "AdAway";
            id = 2;
          }
          {
            enabled = true;
            url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
            name = "StevenBlack Unified";
            id = 3;
          }
          # Privacy & Tracking
          {
            enabled = true;
            url = "https://raw.githubusercontent.com/easylist/easylist/master/easyprivacy/easyprivacy_general.txt";
            name = "EasyPrivacy";
            id = 4;
          }
          {
            enabled = true;
            url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_4.txt";
            name = "AdGuard Tracking Protection";
            id = 5;
          }
          {
            enabled = true;
            url = "https://raw.githubusercontent.com/crazy-max/WindowsSpyBlocker/master/data/hosts/spy.txt";
            name = "WindowsSpyBlocker";
            id = 6;
          }
          # Malware & Security
          {
            enabled = true;
            url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_8.txt";
            name = "NoCoin (crypto mining)";
            id = 7;
          }
          {
            enabled = true;
            url = "https://raw.githubusercontent.com/DandelionSprout/adfilt/master/Alternate%20versions%20Anti-Malware%20List/AntiMalwareHosts.txt";
            name = "Dandelion Sprout Anti-Malware";
            id = 8;
          }
          {
            enabled = true;
            url = "https://urlhaus.abuse.ch/downloads/hostfile/";
            name = "URLhaus Malware";
            id = 9;
          }
          # Annoyances
          {
            enabled = true;
            url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_14.txt";
            name = "AdGuard Annoyances";
            id = 10;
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

  };
}
