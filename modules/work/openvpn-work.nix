{ config, pkgs, lib, ... }:

let
  cfg = config.roles.workstation;

  openvpnDnsScript = pkgs.writeShellScript "openvpn-resolved" ''
    set -euo pipefail

    if [ -z "''${dev:-}" ]; then
      exit 0
    fi

    if [ "''${script_type:-}" = "up" ]; then
      dns_servers=()
      search_domains=()

      for option_name in ''${!foreign_option_@}; do
        option_value="''${!option_name}"
        case "$option_value" in
          *"dhcp-option DNS "*)
            dns_servers+=("''${option_value#*DNS }")
            ;;
          *"dhcp-option DOMAIN-SEARCH "*)
            read -ra domains <<< "''${option_value#*DOMAIN-SEARCH }"
            search_domains+=("''${domains[@]}")
            ;;
          *"dhcp-option DOMAIN "*)
            search_domains+=("''${option_value#*DOMAIN }")
            ;;
        esac
      done

      if ((''${#dns_servers[@]})); then
        ${pkgs.systemd}/bin/resolvectl dns "$dev" "''${dns_servers[@]}"
      fi

      # Prefix domains with ~ for split DNS (only these domains use VPN DNS)
      if ((''${#search_domains[@]})); then
        split_domains=()
        for d in "''${search_domains[@]}"; do
          split_domains+=("~$d")
        done
        ${pkgs.systemd}/bin/resolvectl domain "$dev" "''${split_domains[@]}"
      fi

      # Don't make VPN the default DNS route (split DNS)
      ${pkgs.systemd}/bin/resolvectl default-route "$dev" false
    else
      ${pkgs.systemd}/bin/resolvectl revert "$dev"
    fi
  '';

  vpnCredsPath = config.sops.secrets.vpn-password.path;

  openvpnWork = pkgs.writeShellScriptBin "openvpn-work" ''
    set -euo pipefail

    read -rsp "OTP: " otp
    echo

    creds=$(mktemp /tmp/vpn-creds.XXXXXX)
    chmod 600 "$creds"

    cleanup() {
      rm -f "$creds"
    }
    trap cleanup EXIT

    {
      echo "$USER"
      echo "$(cat ${vpnCredsPath})$otp"
    } > "$creds"

    run0 ${pkgs.openvpn}/sbin/openvpn \
      --config /home/npilosov/ovpn-f-gpmd.ovpn \
      --auth-user-pass "$creds" \
      --auth-nocache \
      --script-security 2 \
      --up ${openvpnDnsScript} \
      --down ${openvpnDnsScript}
  '';
in
{
  config = lib.mkIf cfg {
    sops.secrets.vpn-password = {
      key = "eap-password";
      owner = config.users.users.npilosov.name;
    };

    # Allow running openvpn without password prompt
    security.polkit.extraConfig = ''
      polkit.addRule(function(action, subject) {
        if (action.id === "org.freedesktop.systemd1.manage-units" &&
            action.lookup("unit") &&
            action.lookup("unit").indexOf("run-") === 0 &&
            subject.user === "npilosov") {
          return polkit.Result.YES;
        }
      });
    '';

    environment.systemPackages = [
      pkgs.openvpn
      pkgs.claude-code
      openvpnWork
    ];
  };
}
