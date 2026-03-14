{ config, pkgs, username, ... }:

{
  security.sudo.enable = false;

  users.users.${username} = {
    isNormalUser = true;
    description = username;
    extraGroups = [ "wheel" "seat" "systemd-journal" ];
    hashedPasswordFile = config.sops.secrets.user-password-hash.path;
    shell = pkgs.zsh;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICTpiGKKRCLxv63jD8n6CP88HkmKP5I/DYZ4VMZKuXbC npilosov@rutube.ru"
    ];
  };

  home-manager.users.${username} = {
    home.username = username;
    home.homeDirectory = "/home/${username}";
    home.stateVersion = "25.11";
  };
}
