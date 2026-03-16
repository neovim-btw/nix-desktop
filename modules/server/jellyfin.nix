{ config, pkgs, lib, ... }:

let
  cfg = config.roles.mediaServer;
in
{
  config = lib.mkIf cfg {
    services.jellyfin.enable = true;

    environment.systemPackages = with pkgs; [
      jellyfin-ffmpeg
      libva-utils
    ];

    hardware.graphics = {
      enable = true;
      extraPackages = with pkgs; [
        libva
        libva-vdpau-driver
        mesa
      ];
    };

    users.users.jellyfin.extraGroups = [ "video" "render" "media" ];
  };
}
