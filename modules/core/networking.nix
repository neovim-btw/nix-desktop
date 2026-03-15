{ config, pkgs, lib, username, ... }:

{
  sops.secrets = {
    wifi-home = {};
    eap-password = {};
  };

  sops.templates."iwd-home".content = ''
    [Security]
    Passphrase=${config.sops.placeholder.wifi-home}

    [Settings]
    AutoConnect=true
  '';

  sops.templates."iwd-rutube".content = ''
    [Security]
    EAP-Method=PEAP
    EAP-Identity=npilosov
    EAP-Password=${config.sops.placeholder.eap-password}
    EAP-PEAP-Phase2-Method=MSCHAPV2

    [Settings]
    AutoConnect=true
  '';

  networking = {
    networkmanager.enable = false;
    useNetworkd = true;
    firewall.enable = true;
    wireless.enable = false;
    wireless.iwd.enable = true;
    wireless.iwd.settings = {
      General = {
        Country = "RU";
      };
    };
  };

  systemd.network.enable = true;
  systemd.network.wait-online.enable = true;
  systemd.network.networks."10-wired" = {
    matchConfig.Type = "ether";
    networkConfig.DHCP = "ipv4";
  };
  systemd.network.networks."20-wlan" = {
    matchConfig.Type = "wlan";
    networkConfig.DHCP = "ipv4";
  };

  services.resolved = {
    enable = true;
    dnsovertls = "opportunistic";
    dnssec = "allow-downgrade";
    extraConfig = ''
      DNS = 9.9.9.9 149.112.112.112
      FallbackDNS = 9.9.9.10 149.112.112.10
    '';
  };

  environment.etc."iwd/Home2_5.psk".source = config.sops.templates."iwd-home".path;
  environment.etc."iwd/RUTUBE.8021x".source = config.sops.templates."iwd-rutube".path;
}
