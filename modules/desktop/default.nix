{ lib, ... }:
{
  options.roles.desktop = lib.mkEnableOption "desktop environment (Sway, foot, audio, fonts)";
  options.roles.mediaCenter = lib.mkEnableOption "media center (Kodi)";

  imports = [
    ./audio.nix
    ./fonts.nix
    ./foot.nix
    ./kodi.nix
    ./mpv.nix
    ./qutebrowser.nix
    ./sway.nix
    ./usb.nix
  ];
}
