{ config, pkgs, lib, theme, username, ... }:

let
  cfg = config.roles.desktop;
  c = theme.hex;
  ui = theme.ui;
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
          "disk-cache-size=536870912"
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
            fg = ui.fg;
            odd.bg = c.bg0;
            even.bg = c.bg0;
            category = {
              fg = ui.accent;
              bg = c.bg1;
              border.top = c.bg1;
              border.bottom = c.bg1;
            };
            item.selected = {
              fg = ui.fg;
              bg = ui.border;
              border.top = ui.border;
              border.bottom = ui.border;
              match.fg = c.bright3;
            };
            match.fg = ui.accent;
            scrollbar = { fg = ui.fg; bg = c.bg0; };
          };

          contextmenu = {
            disabled = { bg = c.bg1; fg = c.bg4; };
            menu = { bg = c.bg0; fg = ui.fg; };
            selected = { bg = ui.border; fg = ui.fg; };
          };

          downloads = {
            bar.bg = c.bg0;
            start = { fg = ui.fg; bg = c.blue; };
            stop = { fg = ui.fg; bg = c.green; };
            error.fg = ui.error;
          };

          hints = {
            fg = c.bg0;
            bg = ui.accent;
            match.fg = c.bright2;
          };

          keyhint = {
            fg = ui.fg;
            bg = c.bg0;
            suffix.fg = ui.accent;
          };

          messages = {
            error   = { fg = c.bg0; bg = ui.error; border = ui.error; };
            warning = { fg = c.bg0; bg = ui.warning; border = ui.warning; };
            info    = { fg = ui.fg; bg = c.bg0; border = c.bg0; };
          };

          prompts = {
            fg = ui.fg;
            bg = c.bg0;
            border = c.bg1;
            selected = { fg = ui.fg; bg = ui.border; };
          };

          statusbar = {
            normal      = { fg = ui.fg; bg = c.bg0; };
            insert      = { fg = c.bg0; bg = c.blue; };
            passthrough = { fg = c.bg0; bg = c.aqua; };
            private     = { fg = ui.fg; bg = c.bg3; };
            command     = { fg = ui.fg; bg = c.bg0; private = { fg = ui.fg; bg = c.bg0; }; };
            caret       = { fg = c.bg0; bg = c.purple; selection = { fg = c.bg0; bg = c.blue; }; };
            progress.bg = c.blue;
            url = {
              fg = ui.fg;
              error.fg = ui.error;
              hover.fg = c.bright4;
              success.http.fg = c.aqua;
              success.https.fg = ui.success;
              warn.fg = ui.warning;
            };
          };

          tabs = {
            bar.bg = c.bg0;
            indicator = { start = c.bg3; stop = c.bg4; error = c.bg4; };
            odd       = { fg = c.fg2; bg = c.bg0; };
            even      = { fg = c.fg2; bg = c.bg0_hard; };
            pinned = {
              odd  = { fg = ui.fg; bg = c.bg1; };
              even = { fg = ui.fg; bg = c.bg1; };
              selected = {
                odd  = { fg = ui.fg; bg = c.bg3; };
                even = { fg = ui.fg; bg = c.bg3; };
              };
            };
            selected = {
              odd  = { fg = ui.fg; bg = c.bg3; };
              even = { fg = ui.fg; bg = c.bg3; };
            };
          };

          webpage = {
            bg = c.bg0;
            preferred_color_scheme = "dark";
            darkmode.enabled = true;
          };
        };
      };
    };
  };
  };
}
