{ config, lib, ... }:

let
  cfg = config.roles.mediaServer;
in
{
  config = lib.mkIf cfg {
    services.navidrome = {
      enable = true;
      settings = {
        Address = "127.0.0.1";
        Port = 4533;
        MusicFolder = "/media/music";
        CoverArtPriority = "cover.*, folder.*, front.*, embedded, external";
        EnableExternalServices = true;
        "LastFM.ApiKey" = "5ff7c358b16f2b0ab7815389e9d820ad";
      };
    };

    users.users.navidrome.extraGroups = [ "media" ];
  };
}
