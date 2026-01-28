{ config, pkgs, ... }:

{
  services.minecraft-server = {
    package = pkgs.papermc;
    enable = true;
    eula = true;
    declarative = true;
    jvmOpts = "-Xms6G -Xmx6G -XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=200 -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M -XX:G1ReservePercent=20 -XX:G1MixedGCCountTarget=4";
    serverProperties = {
      online-mode = false;
      view-distance = 20;
      simulation-distance = 12;
      "enable-rcon" = true;
      "rcon.password" = "5566";
      "rcon.port" = 25575;
    };
  };
}
