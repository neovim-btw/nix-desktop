{ config, pkgs, lib, username, ... }:

let
  cfg = config.roles.mediaCenter;
in
{
  config = lib.mkIf cfg {
    users.users.${username}.extraGroups = [ "input" ];

    home-manager.users.${username} = {
      programs.kodi = {
        enable = true;
        package = pkgs.kodi-wayland.withPackages (p: [ p.joystick p.jellyfin ]);

        sources = {
          video = {
            default = "";
            source = [
              { name = "Movies"; path = "/mnt/media/movies"; allowsharing = "true"; }
              { name = "TV Shows"; path = "/mnt/media/tv"; allowsharing = "true"; }
            ];
          };
          music = {
            default = "";
            source = [
              { name = "Music"; path = "/mnt/media/music"; allowsharing = "true"; }
            ];
          };
        };
      };

      programs.zsh.initContent = lib.mkAfter ''
        kd() {
          swaymsg workspace TV
          kodi &
          local kodi_pid=$!
          sleep 1
          swaymsg workspace I
          while kill -0 $kodi_pid 2>/dev/null; do
            swaymsg '[app_id="kodi"] move to workspace TV, fullscreen enable' 2>/dev/null
            sleep 2
          done
        }
      '';

      wayland.windowManager.sway.extraConfig = lib.mkAfter ''
        for_window [app_id="kodi"] move to workspace TV, fullscreen enable
        for_window [class="Kodi"] move to workspace TV, fullscreen enable
      '';
    };
  };
}
