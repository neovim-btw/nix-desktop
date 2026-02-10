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

      extract() {
        if [ -f "$1" ]; then
          case "$1" in
            *.tar.bz2) tar xjf "$1" ;;
            *.tar.gz) tar xzf "$1" ;;
            *.tar.xz) tar xJf "$1" ;;
            *.tar.zst) tar --use-compress-program=unzstd -xf "$1" ;;
            *.tar) tar xf "$1" ;;
            *.tbz2) tar xjf "$1" ;;
            *.tgz) tar xzf "$1" ;;
            *.zip) unzip "$1" ;;
            *.7z) 7z x "$1" ;;
            *.rar) unrar x "$1" ;;
            *.gz) gunzip "$1" ;;
            *.bz2) bunzip2 "$1" ;;
            *.xz) unxz "$1" ;;
            *.zst) unzstd "$1" ;;
            *) echo "extract: cannot extract '$1'" ;;
          esac
        else
          echo "extract: '$1' is not a file"
        fi
      }
    '';
    
    shellAliases = {
      run0 = "run0 --background=";
      cat = "bat --no-pager";
      ls = "eza";
    };
  };
}
