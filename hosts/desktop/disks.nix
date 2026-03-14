{ config, ... }:

{
  fileSystems."/mnt/data" = {
    device = "/dev/disk/by-uuid/32d98f02-a7be-4d59-b951-e7c68fc1c7cf";
    fsType = "ext4";
    options = [
      "nofail"
      "noauto"
      "x-systemd.automount"
      "x-systemd.device-timeout=1s"
    ];
  };
}
