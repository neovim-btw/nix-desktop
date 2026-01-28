{ config, pkgs, ... }:

{
  programs.steam.enable = true;

  environment.sessionVariables = {
    ENABLE_VKBASALT = "1";
  };
}
