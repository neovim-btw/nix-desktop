{ config, pkgs, ... }:

let
  theme = import ./theme.nix;
  gruvboxRaw = theme.gruvbox;
  # Add # prefix to all colors for qutebrowser
  gruvbox = builtins.mapAttrs (name: value: "#${value}") gruvboxRaw;
in
{
  programs.qutebrowser = {
    enable = true;

    settings = {
      # Font settings
      fonts = {
        default_family = "Terminus";
        default_size = "12pt";
      };

      # Colors - Gruvbox Dark theme
      colors = {
        # Background color of the completion widget
        completion = {
          fg = gruvbox.fg1;
          odd.bg = gruvbox.bg0;
          even.bg = gruvbox.bg0;

          category = {
            fg = gruvbox.yellow;
            bg = gruvbox.bg1;
            border.top = gruvbox.bg1;
            border.bottom = gruvbox.bg1;
          };

          item.selected = {
            fg = gruvbox.fg1;
            bg = gruvbox.bg2;
            border.top = gruvbox.bg2;
            border.bottom = gruvbox.bg2;
            match.fg = gruvbox.bright3;
          };

          match.fg = gruvbox.yellow;
          scrollbar = {
            fg = gruvbox.fg1;
            bg = gruvbox.bg0;
          };
        };

        # Context menu colors
        contextmenu = {
          disabled = {
            bg = gruvbox.bg1;
            fg = gruvbox.bg4;
          };
          menu = {
            bg = gruvbox.bg0;
            fg = gruvbox.fg1;
          };
          selected = {
            bg = gruvbox.bg2;
            fg = gruvbox.fg1;
          };
        };

        # Download bar colors
        downloads = {
          bar.bg = gruvbox.bg0;
          start = {
            fg = gruvbox.fg1;
            bg = gruvbox.blue;
          };
          stop = {
            fg = gruvbox.fg1;
            bg = gruvbox.green;
          };
          error.fg = gruvbox.bright1;
        };

        # Hints colors
        hints = {
          fg = gruvbox.bg0;
          bg = gruvbox.yellow;
          match.fg = gruvbox.bright2;
        };

        # Keyhint widget colors
        keyhint = {
          fg = gruvbox.fg1;
          bg = gruvbox.bg0;
          suffix.fg = gruvbox.yellow;
        };

        # Messages colors
        messages = {
          error = {
            fg = gruvbox.bg0;
            bg = gruvbox.bright1;
            border = gruvbox.bright1;
          };
          warning = {
            fg = gruvbox.bg0;
            bg = gruvbox.orange;
            border = gruvbox.orange;
          };
          info = {
            fg = gruvbox.fg1;
            bg = gruvbox.bg0;
            border = gruvbox.bg0;
          };
        };

        # Prompts colors
        prompts = {
          fg = gruvbox.fg1;
          bg = gruvbox.bg0;
          border = gruvbox.bg1;
          selected = {
            fg = gruvbox.fg1;
            bg = gruvbox.bg2;
          };
        };

        # Statusbar colors
        statusbar = {
          normal = {
            fg = gruvbox.fg1;
            bg = gruvbox.bg0;
          };
          insert = {
            fg = gruvbox.bg0;
            bg = gruvbox.blue;
          };
          passthrough = {
            fg = gruvbox.bg0;
            bg = gruvbox.aqua;
          };
          private = {
            fg = gruvbox.fg1;
            bg = gruvbox.bg3;
          };
          command = {
            fg = gruvbox.fg1;
            bg = gruvbox.bg0;
            private = {
              fg = gruvbox.fg1;
              bg = gruvbox.bg0;
            };
          };
          caret = {
            fg = gruvbox.bg0;
            bg = gruvbox.purple;
            selection = {
              fg = gruvbox.bg0;
              bg = gruvbox.blue;
            };
          };
          progress.bg = gruvbox.blue;
          url = {
            fg = gruvbox.fg1;
            error.fg = gruvbox.bright1;
            hover.fg = gruvbox.bright4;
            success.http.fg = gruvbox.aqua;
            success.https.fg = gruvbox.green;
            warn.fg = gruvbox.orange;
          };
        };

        # Tab colors - monochrome
        tabs = {
          bar.bg = gruvbox.bg0;
          indicator = {
            start = gruvbox.bg3;
            stop = gruvbox.bg4;
            error = gruvbox.bg4;
          };
          odd = {
            fg = gruvbox.fg2;
            bg = gruvbox.bg0;
          };
          even = {
            fg = gruvbox.fg2;
            bg = gruvbox.bg0_hard;
          };
          pinned = {
            odd = {
              fg = gruvbox.fg1;
              bg = gruvbox.bg1;
            };
            even = {
              fg = gruvbox.fg1;
              bg = gruvbox.bg1;
            };
            selected = {
              odd = {
                fg = gruvbox.fg1;
                bg = gruvbox.bg3;
              };
              even = {
                fg = gruvbox.fg1;
                bg = gruvbox.bg3;
              };
            };
          };
          selected = {
            odd = {
              fg = gruvbox.fg1;
              bg = gruvbox.bg3;
            };
            even = {
              fg = gruvbox.fg1;
              bg = gruvbox.bg3;
            };
          };
        };

        # Webpage colors
        webpage = {
          bg = gruvbox.bg0;
          preferred_color_scheme = "dark";
          darkmode.enabled = true;
        };
      };
    };
  };
}
