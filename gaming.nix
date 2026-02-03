{ pkgs, ... }:
{
  programs.steam = {
    enable = true;
    extest.enable = true;
    gamescopeSession.enable = true;
    extraCompatPackages = with pkgs; [ proton-ge-bin ];
  };
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;
  services.udev.packages = with pkgs; [ game-devices-udev-rules ];
}
