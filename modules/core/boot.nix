{ ... }:

{
  boot.initrd.systemd.enable = true;

  system.nixos-init.enable = true;
  system.etc.overlay.enable = true;
  services.userborn.enable = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.plymouth.enable = true;
  boot.consoleLogLevel = 0;
  boot.initrd.verbose = false;
  boot.tmp.useTmpfs = true;

  services.dbus.implementation = "broker";
}
