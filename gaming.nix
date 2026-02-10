{ pkgs, username, ... }:
{
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
    extraCompatPackages = with pkgs; [ proton-ge-bin ];
  };
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;
  services.udev.packages = with pkgs; [ game-devices-udev-rules ];
  environment.systemPackages = with pkgs; [
    pcsx2
    retroarch
    rogue
    nethack
    cataclysm-dda
  ];

  home-manager.users.${username}.xdg.configFile."vkBasalt/vkBasalt.conf".text = ''
    effects = cas:smaa
    casSharpness = 0.5
  '';
}
