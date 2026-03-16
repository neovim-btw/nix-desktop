{ config, pkgs, lib, ... }:

let
  cfg = config.roles.nixCache;
  flakePath = config.programs.nh.flake;
in
{
  config = lib.mkIf cfg {
    systemd.services.cache-builder = {
      description = "Build desktop/laptop configs to populate cache";
      serviceConfig = {
        Type = "oneshot";
        DynamicUser = true;
      };
      script = ''
        cd ${flakePath}
        ${pkgs.git}/bin/git pull
        ${pkgs.nix}/bin/nix build .#nixosConfigurations.desktop.config.system.build.toplevel --no-link
        ${pkgs.nix}/bin/nix build .#nixosConfigurations.laptop.config.system.build.toplevel --no-link
      '';
    };

    systemd.timers.cache-builder = {
      description = "Timer for cache-builder service";
      wantedBy = [ "timers.target" ];
      timerConfig = {
        OnCalendar = "daily";
        Persistent = true;
      };
    };
  };
}
