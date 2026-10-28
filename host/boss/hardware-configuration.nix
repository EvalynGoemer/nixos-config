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
    "ahci"
    "nvme"
    "usb_storage"
    "usbhid"
    "sd_mod"
    "sr_mod"
    "rtsx_usb_sdmmc"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/467bb9c7-aef1-4507-9181-4b040c0f3c5c";
    fsType = "btrfs";
    options = [
      "subvol=root"
      "compress=zstd:3"
    ];
  };

  fileSystems."/home" = {
    device = "/dev/disk/by-uuid/467bb9c7-aef1-4507-9181-4b040c0f3c5c";
    fsType = "btrfs";
    options = [
      "subvol=home"
      "compress=zstd:3"
    ];
  };

  fileSystems."/nix" = {
    device = "/dev/disk/by-uuid/467bb9c7-aef1-4507-9181-4b040c0f3c5c";
    fsType = "btrfs";
    options = [
      "subvol=nix"
      "compress=zstd:3"
      "noatime"
    ];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/28E7-9634";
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
