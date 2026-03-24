{
  config,
  lib,
  ...
}:

let
  cfg = config.roles.yggdrasil-dns;
  yggAddr = config.roles.yggdrasil.address;

  # All services available via *.ygg
  services = [
    "transmission"
    "navidrome"
    "jellyfin"
    "matrix"
    "tuwunel"
    "livekit"
    "cache"
    "grafana"
    "files"
    "adguard"
    "heimdall"
  ];

  # Generate rewrites: foo.ygg -> server's yggdrasil address
  dnsRewrites = map (name: {
    domain = "${name}.ygg";
    answer = yggAddr;
  }) services;

in
{
  options.roles.yggdrasil-dns = lib.mkEnableOption "Yggdrasil DNS rewrites via AdGuard";

  config = lib.mkIf cfg {
    assertions = [
      {
        assertion = config.roles.yggdrasil.enable;
        message = "yggdrasil-dns requires yggdrasil to be enabled";
      }
      {
        assertion = config.roles.adguardhome;
        message = "yggdrasil-dns requires adguardhome to be enabled";
      }
      {
        assertion = yggAddr != null;
        message = ''
          yggdrasil-dns requires roles.yggdrasil.address to be set.
          Run `yggdrasilctl getSelf` on the server to get the address.
        '';
      }
    ];

    # Bind AdGuard to Yggdrasil interface
    services.adguardhome.settings.dns.bind_hosts = lib.mkForce [
      "192.168.1.167" # LAN (keep for local devices)
      yggAddr # Yggdrasil mesh
    ];

    # DNS rewrites for *.ygg -> server
    services.adguardhome.settings.dns.rewrites = dnsRewrites;

    # Ensure .ygg queries aren't blocked by filters
    services.adguardhome.settings.user_rules = lib.mkAfter [
      "@@||*.ygg^"
    ];
  };
}
