{ pkgs, username, ... }:

{
  services.flatpak.enable = false;
  services.speechd.enable = false;
  services.fwupd.enable = true;

  home-manager.users.${username} = {
    programs.rtorrent.enable = true;
    programs.home-manager.enable = true;

    home.packages = with pkgs; [
      amneziawg-go
      amneziawg-tools
      distrobox
      dust
      impala
      jellyfin-mpv-shim
      nerd-fonts.terminess-ttf
      p7zip
      sops
      tg
      wiremix
    ];
  };
}
