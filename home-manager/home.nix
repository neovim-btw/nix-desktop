{ config, pkgs, ... }:

let
  theme = import ./theme.nix;
  gruvbox = theme.gruvbox;
  
  nixvim = import (builtins.fetchGit {
    url = "https://github.com/nix-community/nixvim";
  });
in
{
  imports = [ 
    ./sway.nix
    ./niri.nix
    ./zsh.nix
    ./foot.nix
    nixvim.homeModules.nixvim
    ./nixvim.nix
    ./work.nix  # Comment out this line for home machines
  ];
  home.username = "npilosov";
  home.homeDirectory = "/home/npilosov";
  home.packages = with pkgs; [
    ungoogled-chromium
    librewolf
    mpv
    dropbear
    gitui
    distrobox
    ripgrep
    openssl
    fzf
    btop
    ansible-lint
    p7zip
    fastfetch
    amneziawg-go
    amneziawg-tools
    lf
    nautilus
    autotiling-rs
    qutebrowser
    rsync
    opencode
    ptyxis
    nmap
    traceroute
    netcat
    uv
    tldr
    wl-clipboard
    fuzzel
  ];
  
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

  home.stateVersion = "25.11";
  programs.home-manager.enable = true;
}
