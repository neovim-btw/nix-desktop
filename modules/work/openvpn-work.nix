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

      if ((''${#search_domains[@]})); then
        ${pkgs.systemd}/bin/resolvectl domain "$dev" "''${search_domains[@]}"
      fi

      ${pkgs.systemd}/bin/resolvectl default-route "$dev" yes
    else
      ${pkgs.systemd}/bin/resolvectl revert "$dev"
    fi
  '';

  openvpnWork = pkgs.writeShellScriptBin "openvpn-work" ''
    exec run0 ${pkgs.openvpn}/sbin/openvpn \
      --config /home/npilosov/ovpn-f-gpmd.ovpn \
      --script-security 2 \
      --up ${openvpnDnsScript} \
      --down ${openvpnDnsScript}
  '';
in
{
  config = lib.mkIf cfg {
    environment.systemPackages = [
      pkgs.openvpn
      pkgs.claude-code
      openvpnWork
    ];
  };
}
