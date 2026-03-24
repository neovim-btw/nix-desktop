{ config, lib, ... }:

let
  cfg = config.roles.adguardhome;
in
{
  config = lib.mkIf cfg {
    # Disable DynamicUser to fix state directory issues with mutableSettings=false
    systemd.services.adguardhome.serviceConfig = {
      DynamicUser = lib.mkForce false;
      User = "adguardhome";
      Group = "adguardhome";
    };
    users.users.adguardhome = {
      isSystemUser = true;
      group = "adguardhome";
      home = "/var/lib/AdGuardHome";
    };
    users.groups.adguardhome = {};

    # Ensure state directory exists with correct ownership
    systemd.tmpfiles.rules = [
      "d /var/lib/AdGuardHome 0700 adguardhome adguardhome -"
    ];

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
          {
            enabled = true;
            url = "https://big.oisd.nl/domainswild";
            name = "OISD Big";
            id = 1;
          }
          {
            enabled = true;
            url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_1.txt";
            name = "AdGuard DNS filter";
            id = 2;
          }
          {
            enabled = true;
            url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_4.txt";
            name = "AdGuard Tracking Protection";
            id = 3;
          }
          {
            enabled = true;
            url = "https://raw.githubusercontent.com/hagezi/dns-blocklists/main/wildcard/pro.txt";
            name = "HaGeZi Pro";
            id = 4;
          }
          {
            enabled = true;
            url = "https://raw.githubusercontent.com/d3ward/toolz/master/src/d3host.txt";
            name = "d3ward";
            id = 5;
          }
        ];

        filtering = {
          protection_enabled = true;
          filtering_enabled = true;
          safe_search.enabled = false;
        };

        user_rules = [
          # Yandex tracking
          "||mc.yandex.ru^"
          "||yandexadexchange.net^"
          "||an.yandex.ru^"
          "||adfox.yandex.ru^"
          "||banners.adfox.ru^"
          "||metrika.yandex.ru^"
          "||metrika.yandex.com^"
          "||appmetrica.yandex.ru^"
          "||appmetrica.yandex.com^"
          "||report.appmetrica.yandex.net^"
          "||mobile.yandex.net^"
          "||awaps.yandex.ru^"
          "||awaps.yandex.net^"
          # TikTok tracking
          "||analytics.tiktok.com^"
          "||log.tiktokv.com^"
          "||log16-normal-c-useast1a.tiktokv.com^"
          "||mon.tiktokv.com^"
          "||tiktokcdn-us.com^"
          "||ibytedtos.com^"
          "||byteoversea.com^"
          "||ibyteimg.com^"
          "||pstatp.com^"
          "||ixigua.com^"
          "||muscdn.com^"
          "||bytedance.com^"
          "||byteimg.com^"
          # Yahoo tracking
          "||analytics.yahoo.com^"
          "||log.fc.yahoo.com^"
          "||ups.analytics.yahoo.com^"
          "||gemini.yahoo.com^"
          "||ads.yahoo.com^"
          "||advertising.yahoo.com^"
          "||adserver.yahoo.com^"
          "||partnerads.ysm.yahoo.com^"
          "||beap.gemini.yahoo.com^"
          "||geo.yahoo.com^"
        ];
      };
    };

  };
}
