{ config, pkgs, lib, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    
    # Just the three plugins you asked for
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
    
    # SSH agent auto-add (same as your fish config)
    initContent = ''
      ssh-add -l &>/dev/null
      if [ $? -eq 1 ]; then
        ssh-add ~/.ssh/id_ed25519 2>/dev/null
      fi
      
      # Custom prompt: [systemtime](currentlocation) $
      setopt PROMPT_SUBST
      PROMPT='[%T](%~) $ '
      export PATH="$HOME/.local/bin:$PATH"
    '';
  };
}
