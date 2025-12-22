{ config, pkgs, lib, ... }:

let
  theme = import ./theme.nix;
  gruvbox = theme.gruvbox;
in
{
  wayland.windowManager.sway = {
    enable = true;
    config = let
      mod = "Mod4";
    in {
      modifier = mod;
      terminal = "footclient";
      menu = "wmenu-run -i -f 'Adwaita Mono 11' -N '#${gruvbox.fg1}' -n '#${gruvbox.bg0_hard}' -M '#${gruvbox.fg1}' -m '#${gruvbox.bg0_hard}' -S '#${gruvbox.fg1}' -s '#${gruvbox.bg0_hard}'";
      
      fonts = {
        names = [ "Adwaita Mono" ];
        size = 11.0;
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
        inner = 0;
        outer = 0;
        smartBorders = "off";
      };
      
      # Window rules
      window = {
        border = 1;
        titlebar = true;
      };
      
      # Floating windows
      floating = {
        border = 1;
        titlebar = true;
      };
      
      keybindings = lib.mkOptionDefault {
        # Application launchers
        "${mod}+Return" = "exec footclient";
        "${mod}+d"      = "exec wmenu-run -i -f 'Adwaita Mono 11' -N '#${gruvbox.fg1}' -n '#${gruvbox.bg0_hard}' -M '#${gruvbox.fg1}' -m '#${gruvbox.bg0_hard}' -S '#${gruvbox.fg1}' -s '#${gruvbox.bg0_hard}'";
        
        # System control
        "${mod}+Shift+r" = "reload";
        "${mod}+Shift+e" = "exec swaymsg exit";
        "${mod}+Shift+q" = "kill";
        
        # Focus movement
        "${mod}+h" = "focus left";
        "${mod}+j" = "focus down";
        "${mod}+k" = "focus up";
        "${mod}+l" = "focus right";
        "${mod}+Left"  = "focus left";
        "${mod}+Down"  = "focus down";
        "${mod}+Up"    = "focus up";
        "${mod}+Right" = "focus right";
        
        # Window movement
        "${mod}+Shift+h" = "move left";
        "${mod}+Shift+j" = "move down";
        "${mod}+Shift+k" = "move up";
        "${mod}+Shift+l" = "move right";
        "${mod}+Shift+Left"  = "move left";
        "${mod}+Shift+Down"  = "move down";
        "${mod}+Shift+Up"    = "move up";
        "${mod}+Shift+Right" = "move right";
        
        # Fullscreen and floating
        "${mod}+f" = "fullscreen toggle";
        "${mod}+Shift+space" = "floating toggle";
        "${mod}+space" = "focus mode_toggle";
        
        # Workspaces
        "${mod}+1" = "workspace number 1";
        "${mod}+2" = "workspace number 2";
        "${mod}+3" = "workspace number 3";
        "${mod}+4" = "workspace number 4";
        "${mod}+5" = "workspace number 5";
        "${mod}+6" = "workspace number 6";
        "${mod}+7" = "workspace number 7";
        "${mod}+8" = "workspace number 8";
        "${mod}+9" = "workspace number 9";
        "${mod}+0" = "workspace number 10";
        
        # Move containers to workspaces
        "${mod}+Shift+1" = "move container to workspace number 1";
        "${mod}+Shift+2" = "move container to workspace number 2";
        "${mod}+Shift+3" = "move container to workspace number 3";
        "${mod}+Shift+4" = "move container to workspace number 4";
        "${mod}+Shift+5" = "move container to workspace number 5";
        "${mod}+Shift+6" = "move container to workspace number 6";
        "${mod}+Shift+7" = "move container to workspace number 7";
        "${mod}+Shift+8" = "move container to workspace number 8";
        "${mod}+Shift+9" = "move container to workspace number 9";
        "${mod}+Shift+0" = "move container to workspace number 10";
        
        # Media keys (if you want them)
        "XF86AudioRaiseVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+";
        "XF86AudioLowerVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        "XF86AudioMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        "XF86MonBrightnessUp" = "exec brightnessctl set +5%";
        "XF86MonBrightnessDown" = "exec brightnessctl set 5%-";
        
        # Screenshot (requires grim and slurp)
        "Print" = "exec grim -g \"$(slurp)\" - | wl-copy";
        "${mod}+Print" = "exec grim -g \"$(slurp)\" ~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png";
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
      
      output = {
        "*" = {
          bg = "#${gruvbox.bg0_hard} solid_color";
        };
      };
      
      bars = [];
      
      startup = [
        { command = "foot --server"; }
        { command = "autotiling-rs"; }
        { command = "swaymsg workspace number 1"; }
      ];
    };
    
    extraConfig = ''
      # Additional sway config that doesn't fit in the NixOS module
      
      # Inhibit idle when fullscreen
      for_window [class=".*"] inhibit_idle fullscreen
      for_window [app_id=".*"] inhibit_idle fullscreen
      
      # Floating windows
      for_window [app_id="pavucontrol"] floating enable
      for_window [app_id="nm-connection-editor"] floating enable
      
      # Opacity (if you want transparency)
      # for_window [class=".*"] opacity 0.95
      # for_window [app_id="foot"] opacity 0.9
    '';
  };
}
