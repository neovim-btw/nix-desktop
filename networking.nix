{ config, pkgs, lib, ... }:

{
  networking = {
    hostName = "nixos";
    networkmanager.enable = false;
    useNetworkd = true;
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
    matchConfig.Name = "enp5s0";
    networkConfig.DHCP = "ipv4";
  };
  systemd.network.networks."20-wlan" = {
    matchConfig.Name = "wlan0";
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
  environment.etc."iwd/Home2_5.psk".text = ''
    [Security]
    Passphrase=Qazxsw1020
  '';
}
