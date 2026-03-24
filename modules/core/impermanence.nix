{ config, lib, username, ... }:

{
  options.impermanence.enable = lib.mkEnableOption "impermanence (stateless root with /persist)";

  config = lib.mkIf config.impermanence.enable {
    fileSystems."/persist".neededForBoot = true;

    environment.persistence."/persist" = {
      hideMounts = true;
      directories = [
        "/var/lib/nixos"
        "/var/lib/systemd"
        "/var/lib/sops-nix"
        "/var/lib/iwd"
        "/var/lib/bluetooth"
        "/var/lib/yggdrasil"
        "/var/log"
      ];
      files = [
        "/etc/machine-id"
      ];
    };

    home-manager.users.${username} = {
      home.persistence."/persist" = {
        directories = [
          ".ssh"
          ".local/share/zsh"
          ".local/share/nvim"
          ".config/qutebrowser"
          ".mozilla"
          ".cache/nix"
          "nix"
          "Documents"
          "Downloads"
        ];
      };
    };
  };
}
