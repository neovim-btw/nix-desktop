{ config, pkgs, lib, ... }:

{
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
      ssh-add -l &>/dev/null
      if [ $? -eq 1 ]; then
        ssh-add ~/.ssh/id_ed25519 2>/dev/null
      fi
      
      setopt PROMPT_SUBST
      PROMPT='[%T](%~) $ '
    '';
    
    shellAliases = {
      run0 = "run0 --background=";
    };
  };
}
