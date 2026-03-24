{ config, lib, pkgs, ... }:

let
  cfg = config.services.amneziawg-client;

  # Generate awg config file
  awgConfig = pkgs.writeText "awg0.conf" ''
    [Interface]
    PrivateKey = PLACEHOLDER_KEY
    Address = ${cfg.address}
    DNS = ${cfg.dns}
    MTU = 1420
    Jc = ${toString cfg.jc}
    Jmin = ${toString cfg.jmin}
    Jmax = ${toString cfg.jmax}
    S1 = ${toString cfg.s1}
    S2 = ${toString cfg.s2}
    H1 = ${toString cfg.h1}
    H2 = ${toString cfg.h2}
    H3 = ${toString cfg.h3}
    H4 = ${toString cfg.h4}
    Table = off

    [Peer]
    PublicKey = ${cfg.publicKey}
    AllowedIPs = 0.0.0.0/0
    Endpoint = ${cfg.endpoint}
    PersistentKeepalive = 25
  '';
in
{
  options.services.amneziawg-client = {
    enable = lib.mkEnableOption "AmneziaWG client with geo-routing";

    privateKeySecret = lib.mkOption {
      type = lib.types.str;
      default = "awg-private-key";
      description = "Name of sops secret containing the private key";
    };

    dns = lib.mkOption {
      type = lib.types.str;
      default = "95.165.80.161";
      description = "DNS server (AdGuard Home public IP)";
    };

    address = lib.mkOption {
      type = lib.types.str;
      default = "10.90.95.9/32";
      description = "Client IP address";
    };

    endpoint = lib.mkOption {
      type = lib.types.str;
      default = "94.242.59.94:443";
      description = "Server endpoint";
    };

    publicKey = lib.mkOption {
      type = lib.types.str;
      default = "FWmFOyOTfDCNz+TEO8SmEscz3pLZonyokbuQTvjdtRU=";
      description = "Server public key";
    };

    # AWG obfuscation parameters
    jc = lib.mkOption { type = lib.types.int; default = 5; };
    jmin = lib.mkOption { type = lib.types.int; default = 49; };
    jmax = lib.mkOption { type = lib.types.int; default = 998; };
    s1 = lib.mkOption { type = lib.types.int; default = 17; };
    s2 = lib.mkOption { type = lib.types.int; default = 110; };
    h1 = lib.mkOption { type = lib.types.int; default = 1378276300; };
    h2 = lib.mkOption { type = lib.types.int; default = 2098855000; };
    h3 = lib.mkOption { type = lib.types.int; default = 1140152793; };
    h4 = lib.mkOption { type = lib.types.int; default = 222002536; };

    bypassRussia = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Route Russian IPs directly, everything else through VPN";
    };

    bypassIPs = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [];
      description = "Additional IPs/CIDRs to route directly (e.g., work VPN endpoint)";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      amneziawg-tools
      amneziawg-go
    ];

    sops.secrets.${cfg.privateKeySecret} = {
      mode = "0400";
    };

    systemd.services.amneziawg = {
      description = "AmneziaWG Client";
      after = [ "network-online.target" "sops-nix.service" ];
      wants = [ "network-online.target" ];
      wantedBy = [ "multi-user.target" ];

      path = with pkgs; [ amneziawg-tools iproute2 coreutils curl jq gawk ];

      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;

        ExecStart = pkgs.writeShellScript "awg-up" ''
          set -e

          # Clean up any existing interface
          ip link del awg0 2>/dev/null || true

          # Create config with actual private key
          CONFIG_DIR=$(mktemp -d)
          PRIVATE_KEY=$(cat ${config.sops.secrets.${cfg.privateKeySecret}.path})
          sed "s|PLACEHOLDER_KEY|$PRIVATE_KEY|" ${awgConfig} > $CONFIG_DIR/awg0.conf
          chmod 600 $CONFIG_DIR/awg0.conf

          # Bring up interface
          awg-quick up $CONFIG_DIR/awg0.conf

          # Get default gateway
          DEFAULT_GW=$(ip route | grep "^default" | head -1 | awk '{print $3}')
          DEFAULT_IF=$(ip route | grep "^default" | head -1 | awk '{print $5}')

          # Add route to VPN endpoint via default gateway
          ENDPOINT_IP="${lib.head (lib.splitString ":" cfg.endpoint)}"
          ip route add $ENDPOINT_IP via $DEFAULT_GW dev $DEFAULT_IF 2>/dev/null || true

          ${lib.optionalString cfg.bypassRussia ''
            # Fetch Russian IP ranges and route them directly
            echo "Fetching Russian IP ranges..."
            curl -s "https://stat.ripe.net/data/country-resource-list/data.json?resource=RU" \
              | jq -r '.data.resources.ipv4[]' \
              | while read cidr; do
                  ip route add "$cidr" via $DEFAULT_GW dev $DEFAULT_IF 2>/dev/null || true
                done
            echo "Russian IPs routed directly"
          ''}

          ${lib.optionalString (cfg.bypassIPs != []) ''
            # Route additional IPs directly (e.g., work VPN)
            ${lib.concatMapStringsSep "\n" (ip: ''
              ip route add ${ip} via $DEFAULT_GW dev $DEFAULT_IF 2>/dev/null || true
            '') cfg.bypassIPs}
            echo "Additional bypass IPs routed directly"
          ''}

          # Default route via VPN (using two /1 routes to override default)
          ip route add 0.0.0.0/1 dev awg0
          ip route add 128.0.0.0/1 dev awg0

          # Cleanup temp config
          rm -rf $CONFIG_DIR

          echo "AmneziaWG connected"
        '';

        ExecStop = pkgs.writeShellScript "awg-down" ''
          ip link del awg0 2>/dev/null || true
          echo "AmneziaWG disconnected"
        '';
      };
    };
  };
}
