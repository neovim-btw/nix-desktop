{ config, pkgs, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_6_18;
  boot.extraModulePackages = with config.boot.kernelPackages; [ amneziawg ];

  boot.kernelParams = [
    "quiet"
    "splash"
    "udev.log_level=3"
    "split_lock_detect=off"
  ];

  boot.kernel.sysctl = {
    "vm.max_map_count" = 2147483642;
    "vm.swappiness" = 10;
    "net.core.default_qdisc" = "fq";
    "net.ipv4.tcp_congestion_control" = "bbr";
  };

  zramSwap.enable = true;
}
