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
    ./work.nix
  ];
  home.username = "npilosov";
  home.homeDirectory = "/home/npilosov";
  home.packages = with pkgs; [
    terminus_font
    terminus_font_ttf
    prismlauncher
    magic-wormhole
    python3
    godot
    vkbasalt
    tg
    ansible_2_16
    dropbear
    sshfs		
    gitui
    distrobox
    ripgrep
    rtorrent
    openssl
    yamlfmt
    bat
    eza
    dust
    fzf
    btop
    ansible-lint
    p7zip
    unzip
    unrar
    zstd
    fastfetch
    amneziawg-go
    amneziawg-tools
    go
    lf
    autotiling-rs
    rsync
    opencode
    nmap
    molecule
    traceroute
    netcat
    uv
    tldr
    wl-clipboard
  ];

 programs.git = {
    enable = true;
    settings.user.name = "npilosov";
    settings.user.email = "npilosov@rutube.ru";
  };
  programs.delta = {
   enable = true;
   enableGitIntegration = true;
   options = {
    navigate = true;
      side-by-side = true;
      line-numbers = true; };
      };
 
  services.ssh-agent.enable = true; 
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    matchBlocks = {
      "*" = {
        extraOptions = {
	  AddKeysToAgent = "yes";
	  IdentityFile = "~/.ssh/id_ed25519";
          StrictHostKeyChecking = "accept-new";
          UserKnownHostsFile = "~/.ssh/known_hosts";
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
 services.udiskie = {
   enable = true;
   automount = true;
   tray = "never";
 };
  home.stateVersion = "25.11";
  programs.home-manager.enable = true;
}
