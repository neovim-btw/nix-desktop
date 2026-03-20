{ pkgs, username, ... }:

{
  services.flatpak.enable = false;
  services.speechd.enable = false;
  services.fwupd.enable = true;

  home-manager.users.${username} = {
    programs.rtorrent.enable = true;
    programs.home-manager.enable = true;
    programs.bat.enable = true;
    programs.btop.enable = true;
    programs.eza.enable = true;
    programs.fastfetch.enable = true;
    programs.jq.enable = true;
    programs.lf.enable = true;
    programs.ripgrep.enable = true;

    programs.tealdeer = {
      enable = true;
      settings = {
        updates.auto_update = true;
      };
    };

    home.packages = with pkgs; [
      amneziawg-go
      amneziawg-tools
      distrobox
      dust
      impala
      imv
      jellyfin-mpv-shim
      p7zip
      sops
      tg
      uutils-coreutils-noprefix
      wiremix
    ];
  };
}
