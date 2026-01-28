{ config, pkgs, lib, ... }:

{
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    
    plugins = [
      {
        name = "zsh-autosuggestions";
        src = pkgs.zsh-autosuggestions;
        file = "share/zsh-autosuggestions/zsh-autosuggestions.zsh";
      }
      {
        name = "zsh-syntax-highlighting";
        src = pkgs.zsh-syntax-highlighting;
        file = "share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh";
      }
      {
        name = "zsh-completions";
        src = pkgs.zsh-completions;
        file = "share/zsh-completions/zsh-completions.plugin.zsh";
      }
    ];
    
    initContent = ''
      # Completion tuning
      zstyle ':completion:*' menu select
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
      zstyle ':completion:*' group-name ""
      zstyle ':completion:*' verbose yes
      zstyle ':completion:*' use-cache on
      zstyle ':completion:*' cache-path ~/.zsh/.zcompcache
      zstyle ':completion:*' completer _extensions _complete _approximate
      setopt AUTO_MENU
      setopt COMPLETE_IN_WORD
      setopt MENU_COMPLETE

      ssh-add -l &>/dev/null
      if [ $? -eq 1 ]; then
        ssh-add ~/.ssh/id_ed25519 2>/dev/null
      fi
      
      setopt PROMPT_SUBST
      PROMPT='[%T](%~) $ '
    '';
    
    shellAliases = {
      run0 = "run0 --background=";
      nixos-rb = "run0 --pty nixos-rebuild switch --flake /etc/nixos#nixos";
    };
  };
}
