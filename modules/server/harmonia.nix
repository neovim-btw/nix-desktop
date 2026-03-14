{ config, lib, ... }:

let
  cfg = config.roles.nixCache;
in
{
  config = lib.mkIf cfg {
    sops.secrets.harmonia-signing-key = {};

    services.harmonia = {
      enable = true;
      signKeyPaths = [ config.sops.secrets.harmonia-signing-key.path ];
      settings = {
        bind = "127.0.0.1:5000";
      };
    };
  };
}
