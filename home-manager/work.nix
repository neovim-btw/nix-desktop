{ config, pkgs, lib, ... }:

{
  programs.zsh.initContent = ''
    if [ -d ~/rutube/.venv ]; then
      source ~/rutube/.venv/bin/activate
    fi
  '';
}
