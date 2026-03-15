{ config, pkgs, lib, theme, username, ... }:

let
  cfg = config.roles.desktop;
  gruvbox = builtins.mapAttrs (name: value: "#${value}") theme.gruvbox;
in
{
  config = lib.mkIf cfg {
    home-manager.users.${username} = {
    programs.qutebrowser = {
      enable = true;

      searchEngines = {
        DEFAULT = "https://html.duckduckgo.com/html/?q={}";
      };

      settings = {
        qt.args = [
          "disk-cache-dir=/run/user/1000/qutebrowser-cache"
          "disk-cache-size=536870912"  # 512MB
          "enable-gpu-rasterization"
          "enable-zero-copy"
          "enable-features=VaapiVideoDecoder,VaapiVideoEncoder"
          "ignore-gpu-blocklist"
          "renderer-process-limit=4"
        ];

        session.lazy_restore = true;

        url.start_pages = "https://html.duckduckgo.com/";
        url.default_page = "https://html.duckduckgo.com/";

        content.blocking.enabled = true;
        content.blocking.method = "adblock";
        content.blocking.adblock.lists = [
          "https://easylist.to/easylist/easylist.txt"
          "https://easylist.to/easylist/easyprivacy.txt"
        ];
        content.dns_prefetch = false;

        spellcheck.languages = [];

        completion.delay = 0;
        completion.height = "30%";
        completion.quick = true;
        completion.show = "auto";
        completion.use_best_match = true;

        fonts = {
          default_family = "TerminessNerdFontMono";
          default_size = "12pt";
        };

        colors = {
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

          hints = {
            fg = gruvbox.bg0;
            bg = gruvbox.yellow;
            match.fg = gruvbox.bright2;
          };

          keyhint = {
            fg = gruvbox.fg1;
            bg = gruvbox.bg0;
            suffix.fg = gruvbox.yellow;
          };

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

          prompts = {
            fg = gruvbox.fg1;
            bg = gruvbox.bg0;
            border = gruvbox.bg1;
            selected = {
              fg = gruvbox.fg1;
              bg = gruvbox.bg2;
            };
          };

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

          webpage = {
            bg = gruvbox.bg0;
            preferred_color_scheme = "dark";
            darkmode.enabled = true;
          };
        };
      };
    };
  };
  };
}
