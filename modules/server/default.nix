{ lib, ... }:
{
  options.roles = {
    server = lib.mkEnableOption "server base (SSH hardening, headless)";
    mediaServer = lib.mkEnableOption "media server (Jellyfin, Navidrome, Transmission)";
    matrix = lib.mkEnableOption "Matrix server (Conduit, Coturn)";
    matrixTuwunel = lib.mkEnableOption "Matrix server (Tuwunel) - testing";
    nixCache = lib.mkEnableOption "Nix binary cache (Harmonia, cache-builder)";
    adguardhome = lib.mkEnableOption "AdGuard Home DNS with DoT/DoH";
    yggdrasil-dns = lib.mkEnableOption "Yggdrasil DNS rewrites (*.ygg -> server)";
  };

  imports = [
    ./cache-builder.nix
    ./caddy.nix
    ./caddy-ygg.nix
    ./conduit.nix
    ./coturn.nix
    ./firewall.nix
    ./harmonia.nix
    ./jellyfin.nix
    ./livekit.nix
    ./media-shared.nix
    ./minecraft-server.nix
    ./monitoring.nix
    ./navidrome.nix
    ./adguardhome.nix
    ./transmission.nix
    ./tuwunel.nix
    ./yggdrasil-dns.nix
  ];
}
