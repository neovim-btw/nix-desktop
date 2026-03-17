{ lib, ... }:

{
  options.roles = {
    desktop = lib.mkEnableOption "desktop environment (Sway, foot, audio, fonts)";
    workstation = lib.mkEnableOption "workstation tools (dev tools, direnv, work packages)";
    gaming = lib.mkEnableOption "gaming (Steam, emulators, gamemode)";
    mediaCenter = lib.mkEnableOption "media center (Kodi)";
    server = lib.mkEnableOption "server base (SSH hardening, headless)";
    mediaServer = lib.mkEnableOption "media server (Jellyfin, Navidrome, Transmission)";
    matrix = lib.mkEnableOption "Matrix server (Conduit, Coturn)";
    matrixTuwunel = lib.mkEnableOption "Matrix server (Tuwunel) - testing";
    nixCache = lib.mkEnableOption "Nix binary cache (Harmonia, cache-builder)";
  };
}
