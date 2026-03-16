{ config, lib, ... }:

let
  cfg = config.roles.mediaServer;
in
{
  config = lib.mkIf cfg {
    users.groups.media = {};

    systemd.tmpfiles.rules = [
      "d /media 0755 root root -"
      "d /media/films 0775 root media -"
      "d /media/music 0775 root media -"
      "d /media/downloads 0775 root media -"
    ];
  };
}
