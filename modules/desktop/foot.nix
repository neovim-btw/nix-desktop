{ config, pkgs, lib, theme, username, ... }:

let
  cfg = config.roles.desktop;
  t = theme.terminal;
  c = t.colors;
in
{
  config = lib.mkIf cfg {
    home-manager.users.${username} = {
    programs.foot = {
      enable = true;
      server.enable = true;

      settings = {
        main = {
          font = "TerminessNerdFontMono:size=15:antialias=false";
          term = "xterm";
          dpi-aware = "no";
        };

        scrollback.lines = 8000;

        cursor = {
          style = "block";
          blink = "yes";
        };

        colors = {
          background = t.bg;
          foreground = t.fg;
        } // c;
      };
    };
  };
  };
}
