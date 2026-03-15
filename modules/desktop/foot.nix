{ config, pkgs, lib, theme, username, ... }:

let
  cfg = config.roles.desktop;
  gruvbox = theme.gruvbox;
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

        scrollback = {
          lines = 8000;
        };

        cursor = {
          style = "block";
          blink = "yes";
        };

        colors = {
          background = gruvbox.bg0_hard;
          foreground = gruvbox.fg1;

          regular0  = gruvbox.regular0;
          regular1  = gruvbox.regular1;
          regular2  = gruvbox.regular2;
          regular3  = gruvbox.regular3;
          regular4  = gruvbox.regular4;
          regular5  = gruvbox.regular5;
          regular6  = gruvbox.regular6;
          regular7  = gruvbox.regular7;

          bright0   = gruvbox.bright0;
          bright1   = gruvbox.bright1;
          bright2   = gruvbox.bright2;
          bright3   = gruvbox.bright3;
          bright4   = gruvbox.bright4;
          bright5   = gruvbox.bright5;
          bright6   = gruvbox.bright6;
          bright7   = gruvbox.bright7;
        };
      };
    };
  };
  };
}
