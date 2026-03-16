{ config, pkgs, lib, ... }:

let
  cfg = config.roles.mediaServer;
in
{
  config = lib.mkIf cfg {
    sops.secrets.transmission-password = {
      owner = "transmission";
      group = "transmission";
    };

    services.transmission = {
      enable = true;
      package = pkgs.transmission_4;
      credentialsFile = config.sops.secrets.transmission-password.path;
      settings = {
        download-dir = "/media/downloads";
        incomplete-dir-enabled = false;
        rpc-bind-address = "127.0.0.1";
        rpc-port = 9091;
        rpc-host-whitelist-enabled = false;
        rpc-authentication-required = true;
        rpc-username = "admin";
      };
    };

    users.users.transmission.extraGroups = [ "media" ];

    systemd.services.transmission.serviceConfig.BindPaths = [ "/media/downloads" "/media/films" "/media/music" ];
  };
}
