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
        monospace = [ "TerminessNerdFontMono" ];
      };
    };

    home-manager.users.${username} = {
      fonts.fontconfig.enable = true;

      xdg.configFile."fontconfig/conf.d/10-bitmap-crisp.conf".text = ''
        <?xml version="1.0"?>
        <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
        <fontconfig>
          <match target="font">
            <test name="family" compare="contains"><string>Terminess</string></test>
            <edit name="antialias" mode="assign"><bool>false</bool></edit>
            <edit name="hinting" mode="assign"><bool>true</bool></edit>
            <edit name="hintstyle" mode="assign"><const>hintfull</const></edit>
            <edit name="embeddedbitmap" mode="assign"><bool>true</bool></edit>
            <edit name="rgba" mode="assign"><const>none</const></edit>
          </match>
        </fontconfig>
      '';
    };
  };
}
