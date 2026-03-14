{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot.initrd.availableKernelModules = [ "xhci_pci" "thunderbolt" "nvme" "usb_storage" "sd_mod" "sdhci_pci" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/c14365d6-5c2c-4707-a81b-45ad7c469426";
      fsType = "ext4";
    };

  boot.initrd.luks.devices."luks-3d1785d1-adb3-492a-8b5b-c7544cab7d75".device = "/dev/disk/by-uuid/3d1785d1-adb3-492a-8b5b-c7544cab7d75";

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/6C11-196B";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };

  swapDevices = [ ];

  networking.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
