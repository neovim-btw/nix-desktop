{ config, pkgs, nixvim, ... }:

let
  theme = import ./theme.nix;
  gruvbox = theme.gruvbox;

in
{
  imports = [
    ./sway.nix
    ./zsh.nix
    ./foot.nix
    ./qutebrowser.nix
    ./mpv.nix
    nixvim.homeModules.nixvim
    ./nixvim.nix
    ./work.nix  # Comment out this line for home machines
  ];
  home.username = "npilosov";
  home.homeDirectory = "/home/npilosov";
  home.packages = with pkgs; [
    terminus_font       # Bitmap PCF/OTB for crisp rendering
    terminus_font_ttf   # TTF version as fallback
  # librewolf
    godot
    vkbasalt
    dropbear
    sshfs		
    gitui
    distrobox
    ripgrep
    openssl
    yamlfmt
    fzf
    btop
    ansible-lint
    p7zip
    fastfetch
    amneziawg-go
    amneziawg-tools
    go
    emptty
    lf
    nautilus
    autotiling-rs
    rsync
    opencode
    nmap
    traceroute
    netcat
    uv
    tldr
    wl-clipboard
  ];

  home.sessionVariables = {
    SHELL = "${pkgs.zsh}/bin/zsh";
  };
  
  programs.git = {
    enable = true;
    settings.user.name = "npilosov";
    settings.user.email = "npilosov@rutube.ru";
  };
  
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    matchBlocks = {
      "*" = {
        extraOptions = {
          StrictHostKeyChecking = "no";
          UserKnownHostsFile = "/dev/null";
        };
      };
    };
  };

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      monospace = [ "Terminus" "Terminus (TTF)" ];
    };
  };
  
  # Fontconfig for crisp bitmap font rendering
  xdg.configFile."fontconfig/conf.d/10-terminus-bitmap.conf".text = ''
    <?xml version="1.0"?>
    <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
    <fontconfig>
      <!-- Disable antialiasing for Terminus bitmap font -->
      <match target="font">
        <test name="family" compare="contains"><string>Terminus</string></test>
        <edit name="antialias" mode="assign"><bool>false</bool></edit>
        <edit name="hinting" mode="assign"><bool>true</bool></edit>
        <edit name="hintstyle" mode="assign"><const>hintfull</const></edit>
        <edit name="embeddedbitmap" mode="assign"><bool>true</bool></edit>
      </match>
    </fontconfig>
  '';

  home.stateVersion = "25.11";
  programs.home-manager.enable = true;
}
