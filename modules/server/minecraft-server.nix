{ config, pkgs, lib, ... }:

let
  cfg = config.roles.server;
in
{
  config = lib.mkIf cfg {
    services.minecraft-server = {
      package = pkgs.papermc;
      enable = true;
      eula = true;
      openFirewall = true;
      declarative = true;

      jvmOpts = builtins.concatStringsSep " " [
        "-Xms3G"
        "-Xmx3G"
        "-XX:+UseZGC"
        "-XX:+ZGenerational"
        "-XX:+UnlockExperimentalVMOptions"
        "-XX:+DisableExplicitGC"
        "-XX:+AlwaysPreTouch"
        "-XX:+ParallelRefProcEnabled"
        "-XX:-UseCompressedOops"
        "-Dlog4j2.formatMsgNoLookups=true"
      ];

      serverProperties = {
        online-mode = false;
        server-port = 25565;
        view-distance = 20;
        simulation-distance = 12;
        "enable-rcon" = true;
        "rcon.password" = "5566";
        "rcon.port" = 25575;
      };
    };
    systemd.services.minecraft-server = {
      wants = ["network-online.target"];
      after = ["network-online.target"];
      wantedBy = [ "multi-user.target" ];
    };
  };
}
