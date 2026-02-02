{ config, pkgs, lib, ... }:

{
  programs.bash = {
    enable = true;
    enableCompletion = true;
    bashrcExtra = ''
      PS1='[\t](\w) $ '
      '';

    shellAliases = {
      run0 = "run0 --background=";
      ls = "eza";
      cat = "bat --paging=never";
    };
  };
}
