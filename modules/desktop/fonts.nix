{ config, pkgs, lib, username, ... }:

let
  cfg = config.roles.desktop;
in
{
  config = lib.mkIf cfg {
    fonts.packages = with pkgs; [
      nerd-fonts.terminess-ttf
      adwaita-fonts
      noto-fonts
    ];

    fonts.fontconfig = {
      allowBitmaps = true;
      useEmbeddedBitmaps = true;
      defaultFonts = {
        sansSerif = [ "Adwaita Sans" "Noto Sans" ];
        serif = [ "Noto Serif" ];
        monospace = [ "Adwaita Mono" ];
      };
    };

    home-manager.users.${username} = {
      fonts.fontconfig.enable = true;

      xdg.configFile."fontconfig/conf.d/10-adwaita.conf".text = ''
        <?xml version="1.0"?>
        <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
        <fontconfig>
          <match target="font">
            <test name="family" compare="contains"><string>Adwaita</string></test>
            <edit name="antialias" mode="assign"><bool>true</bool></edit>
            <edit name="hinting" mode="assign"><bool>true</bool></edit>
            <edit name="hintstyle" mode="assign"><const>hintslight</const></edit>
          </match>
        </fontconfig>
      '';
    };
  };
}
