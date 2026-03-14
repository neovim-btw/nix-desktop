{ config, pkgs, lib, theme, username, ... }:

let
  cfg = config.roles.desktop;
  gruvbox = theme.gruvbox;
in
{
  config = lib.mkIf cfg {
    hardware.graphics.enable = true;
  services.upower.enable = true;
  services.xserver.xkb.layout = "us,ru";

  security.polkit.enable = true;

  programs.sway = {
    enable = true;
    extraPackages = with pkgs; [
      brightnessctl
      grim
      swayidle
    ];
  };

  programs.uwsm = {
    enable = true;
    waylandCompositors.sway = {
      prettyName = "Sway";
      comment = "Sway compositor managed by UWSM";
      binPath = "/etc/profiles/per-user/${username}/bin/sway";
    };
  };

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [];
    config.common.default = "wlr";
  };

  security.pam.services.waylock = {};

  home-manager.users.${username} = {
    home.packages = with pkgs; [
      autotiling-rs
      wl-clipboard
      waylock
    ];

    systemd.user.sessionVariables = {
      PATH = "/run/current-system/sw/bin:/etc/profiles/per-user/${username}/bin";
    };

    home.pointerCursor = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
      size = 20;
      gtk.enable = true;
      x11.enable = true;
    };

    programs.tofi = {
      enable = true;
      settings = {
        font = "TerminessNerdFontMono";
        font-size = 12;
        background-color = "#${gruvbox.bg0_hard}";
        text-color = "#${gruvbox.fg1}";
        selection-color = "#${gruvbox.fg0}";
        selection-background = "#${gruvbox.bg2}";
        prompt-text = " run: ";
        prompt-color = "#${gruvbox.fg2}";
        input-color = "#${gruvbox.fg1}";
        input-background = "#${gruvbox.bg0_hard}";
        border-width = 1;
        border-color = "#${gruvbox.bg2}";
        outline-width = 0;
        width = 800;
        height = 400;
        margin-top = 100;
        corner-radius = 0;
        padding-left = 8;
        padding-right = 8;
        padding-top = 8;
        padding-bottom = 8;
        result-spacing = 4;
        anchor = "top";
        output = "";
        horizontal = false;
        hide-cursor = true;
        drun-launch = true;
      };
    };

    wayland.windowManager.sway = {
      enable = true;
      config = let
        mod = "Mod4";
      in {
        modifier = mod;
        terminal = "footclient";
        menu = "tofi-drun";

        fonts = {
          names = [ "TerminessNerdFontMono" ];
          size = 12.0;
        };

        colors = {
          background = "#${gruvbox.bg0_hard}";
          focused = {
            border      = "#${gruvbox.bg3}";
            background  = "#${gruvbox.bg0_hard}";
            text        = "#${gruvbox.fg1}";
            indicator   = "#${gruvbox.bg3}";
            childBorder = "#${gruvbox.bg3}";
          };
          unfocused = {
            border      = "#${gruvbox.bg2}";
            background  = "#${gruvbox.bg0_hard}";
            text        = "#${gruvbox.fg1}";
            indicator   = "#${gruvbox.bg2}";
            childBorder = "#${gruvbox.bg2}";
          };
          focusedInactive = {
            border      = "#${gruvbox.bg2}";
            background  = "#${gruvbox.bg0_hard}";
            text        = "#${gruvbox.fg1}";
            indicator   = "#${gruvbox.bg2}";
            childBorder = "#${gruvbox.bg2}";
          };
          urgent = {
            border      = "#${gruvbox.bg3}";
            background  = "#${gruvbox.bg0_hard}";
            text        = "#${gruvbox.fg1}";
            indicator   = "#${gruvbox.bg3}";
            childBorder = "#${gruvbox.bg3}";
          };
        };

        gaps = {
          inner = 4;
          outer = 0;
          smartBorders = "off";
        };

        window = {
          border = 1;
          titlebar = false;
        };

        floating = {
          border = 1;
          titlebar = false;
        };

        keybindings = lib.mkOptionDefault {
          "${mod}+Return" = "exec footclient";
          "${mod}+d"      = "exec tofi-drun";

          "${mod}+Escape" = "exec waylock -ignore-empty-password -init-color 0x${gruvbox.bg0_hard} -input-color 0x${gruvbox.bg0_hard} -fail-color 0x${gruvbox.bg3}";

          "${mod}+Shift+r" = "reload";
          "${mod}+Shift+e" = "exec swaymsg exit";
          "${mod}+Shift+q" = "kill";

          "${mod}+h" = "focus left";
          "${mod}+j" = "focus down";
          "${mod}+k" = "focus up";
          "${mod}+l" = "focus right";
          "${mod}+Left"  = "focus left";
          "${mod}+Down"  = "focus down";
          "${mod}+Up"    = "focus up";
          "${mod}+Right" = "focus right";

          "${mod}+Shift+h" = "move left";
          "${mod}+Shift+j" = "move down";
          "${mod}+Shift+k" = "move up";
          "${mod}+Shift+l" = "move right";
          "${mod}+Shift+Left"  = "move left";
          "${mod}+Shift+Down"  = "move down";
          "${mod}+Shift+Up"    = "move up";
          "${mod}+Shift+Right" = "move right";

          "${mod}+f" = "fullscreen toggle";
          "${mod}+Shift+space" = "floating toggle";
          "${mod}+space" = "focus mode_toggle";

          "${mod}+1" = "workspace I";
          "${mod}+2" = "workspace II";
          "${mod}+3" = "workspace III";
          "${mod}+4" = "workspace IV";
          "${mod}+5" = "workspace V";
          "${mod}+6" = "workspace VI";
          "${mod}+7" = "workspace VII";
          "${mod}+8" = "workspace VIII";
          "${mod}+9" = "workspace IX";
          "${mod}+0" = "workspace X";

          "${mod}+Shift+1" = "move container to workspace I";
          "${mod}+Shift+2" = "move container to workspace II";
          "${mod}+Shift+3" = "move container to workspace III";
          "${mod}+Shift+4" = "move container to workspace IV";
          "${mod}+Shift+5" = "move container to workspace V";
          "${mod}+Shift+6" = "move container to workspace VI";
          "${mod}+Shift+7" = "move container to workspace VII";
          "${mod}+Shift+8" = "move container to workspace VIII";
          "${mod}+Shift+9" = "move container to workspace IX";
          "${mod}+Shift+0" = "move container to workspace X";

          "XF86AudioRaiseVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+";
          "XF86AudioLowerVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
          "XF86AudioMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          "XF86MonBrightnessUp" = "exec brightnessctl set +5%";
          "XF86MonBrightnessDown" = "exec brightnessctl set 5%-";

          "Print" = "exec grim -g \"$(slurp)\" - | wl-copy";
          "${mod}+Print" = "exec grim -g \"$(slurp)\" ~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png";

          "${mod}+t" = "move container to workspace TV";
          "${mod}+Shift+t" = "workspace TV";
          "${mod}+g" = "move container to workspace I; workspace I";
        };

        input = {
          "type:keyboard" = {
            xkb_layout = "us,ru";
            xkb_options = "grp:alt_shift_toggle";
          };
          "type:touchpad" = {
            tap = "enabled";
            natural_scroll = "enabled";
            dwt = "enabled";
          };
        };

        seat."*" = {
          xcursor_theme = "Adwaita 20";
        };

        output = {
          "*" = {
            bg = "#${gruvbox.bg0_hard} solid_color";
          };
          "DP-2" = {
            mode = "2560x1440@164.834Hz";
            position = "0 0";
          };
          "HDMI-A-1" = {
            mode = "3840x2160@120Hz";
          };
        };

        workspaceOutputAssign = [
          { workspace = "I"; output = "DP-2"; }
          { workspace = "II"; output = "DP-2"; }
          { workspace = "III"; output = "DP-2"; }
          { workspace = "IV"; output = "DP-2"; }
          { workspace = "V"; output = "DP-2"; }
          { workspace = "VI"; output = "DP-2"; }
          { workspace = "VII"; output = "DP-2"; }
          { workspace = "VIII"; output = "DP-2"; }
          { workspace = "IX"; output = "DP-2"; }
          { workspace = "X"; output = "DP-2"; }
          { workspace = "TV"; output = "HDMI-A-1"; }
        ];

        bars = [];

        startup = [
          { command = "foot --server"; }
          { command = "autotiling-rs"; }
          { command = "swaymsg workspace I"; }
        ];
      };

      extraConfig = ''
        focus_wrapping workspace

        for_window [class=".*"] inhibit_idle fullscreen
        for_window [app_id=".*"] inhibit_idle fullscreen

        for_window [workspace="TV"] fullscreen enable

        for_window [app_id="pavucontrol"] floating enable
        for_window [app_id="nm-connection-editor"] floating enable

        for_window [class="gamescope"] move to workspace TV, fullscreen enable
        for_window [app_id="gamescope"] move to workspace TV, fullscreen enable

        no_focus [workspace="TV"]
      '';
    };
  };
  };
}
