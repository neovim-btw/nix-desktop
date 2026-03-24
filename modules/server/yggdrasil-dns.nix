{
  config,
  lib,
  ...
}:

let
  cfg = config.roles.yggdrasil-dns;
  yggAddr = config.roles.yggdrasil.address;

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

  dnsRewrites = map (name: {
    domain = "${name}.ygg";
    answer = yggAddr;
  }) services;

in
{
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

    services.adguardhome.settings.dns.bind_hosts = lib.mkForce [
      "192.168.1.167"
      yggAddr
    ];

    services.adguardhome.settings.dns.rewrites = dnsRewrites;

    services.adguardhome.settings.user_rules = lib.mkAfter [
      "@@||*.ygg^"
    ];
  };
}
