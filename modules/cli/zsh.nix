{ config, pkgs, lib, username, ... }:

{
  programs.zsh.enable = true;

  home-manager.users.${username} = {
    programs.fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    programs.bat.enable = true;
    programs.btop.enable = true;
    programs.eza.enable = true;
    programs.fastfetch.enable = true;
    programs.jq.enable = true;
    programs.lf.enable = true;
    programs.ripgrep.enable = true;

    programs.tealdeer = {
      enable = true;
      settings = {
        updates.auto_update = true;
      };
    };

    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      initContent = ''
        PROMPT='{%m}[%T](%~) $ '

        gs() {
          swaymsg workspace TV
          gamescope -W 3840 -H 2160 -w 3840 -h 2160 -f -r 120 -e --steam --force-grab-cursor -- steam -tenfoot -gamepadui &
          local gs_pid=$!
          sleep 1
          swaymsg workspace I
          while kill -0 $gs_pid 2>/dev/null; do
            swaymsg '[class="gamescope"] move to workspace TV, fullscreen enable' 2>/dev/null
            sleep 2
          done
        }
        '';
      shellAliases = {
        run0 = "run0 --background=";
      };
    };
  };
}
