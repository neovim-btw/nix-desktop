{ config, pkgs, lib, username, ... }:

let
  cfg = config.roles.gaming;
in
{
  config = lib.mkIf cfg {
    programs.steam = {
      enable = true;
      gamescopeSession.enable = true;
      extraCompatPackages = with pkgs; [ proton-ge-bin ];
    };
    programs.gamemode.enable = true;
    programs.gamescope = {
      enable = true;
      capSysNice = true;
    };
    services.udev.packages = with pkgs; [ game-devices-udev-rules ];

    home-manager.users.${username}.home.packages = with pkgs; [
      prismlauncher
      godot
      pcsx2
      retroarch
      rogue
      nethack
      cataclysm-dda
      vkbasalt
    ];
  };
}
