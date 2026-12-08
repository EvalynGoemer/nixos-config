{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "nvme"
    "usbhid"
    "usb_storage"
    "sd_mod"
    "sdhci_pci"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/9aa6b8e5-f838-4019-b203-f74c7632de24";
    fsType = "btrfs";
    options = [
      "subvol=root"
      "compress=zstd:3"
    ];
  };

  fileSystems."/home" = {
    device = "/dev/disk/by-uuid/9aa6b8e5-f838-4019-b203-f74c7632de24";
    fsType = "btrfs";
    options = [
      "subvol=home"
      "compress=zstd:3"
    ];
  };

  fileSystems."/srv/docker" = {
    device = "/dev/disk/by-uuid/9aa6b8e5-f838-4019-b203-f74c7632de24";
    fsType = "btrfs";
    options = [
      "subvol=docker"
      "compress=zstd:3"
    ];
  };

  fileSystems."/nix" = {
    device = "/dev/disk/by-uuid/9aa6b8e5-f838-4019-b203-f74c7632de24";
    fsType = "btrfs";
    options = [
      "subvol=nix"
      "compress=zstd:5"
      "noatime"
    ];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/D45E-B860";
    fsType = "vfat";
    options = [
      "fmask=0022"
      "dmask=0022"
    ];
  };

  swapDevices = [ ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
