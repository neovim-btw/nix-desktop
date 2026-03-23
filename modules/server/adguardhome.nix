{ config, lib, ... }:

let
  cfg = config.roles.adguardhome;
in
{
  config = lib.mkIf cfg {
    # ACME cert for DoT - use Caddy's internal ACME
    # Caddy automatically gets certs; we symlink them for AdGuard Home
    systemd.services.adguardhome-cert-setup = {
      description = "Setup AdGuard Home TLS certificates from Caddy";
      wantedBy = [ "adguardhome.service" ];
      before = [ "adguardhome.service" ];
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
          chown -R adguardhome:adguardhome /var/lib/adguardhome-certs
          chmod 600 /var/lib/adguardhome-certs/*.pem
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

  };
}
