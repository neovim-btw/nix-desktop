{ config, pkgs, ... }:

let
  theme = import ./theme.nix;
  gruvbox = theme.gruvbox;
in
{
  programs.foot = {
    enable = true;

    settings = {
      main = {
        # Terminus bitmap font - available sizes: 6x12, 8x14, 8x16, 10x20, 11x22, 12x24, 14x28, 16x32
        font = "Terminus:size=15:antialias=false";
        term = "xterm-256color";
        dpi-aware = "no";  # Use exact pixel sizes for bitmap fonts
        shell = "${pkgs.zsh}/bin/zsh";
      };

      scrollback = {
        lines = 8000;
      };

      cursor = {
        style = "block";
        blink = "no";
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
}
