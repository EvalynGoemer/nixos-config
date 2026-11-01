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
    "nvme"
    "xhci_pci"
    "ahci"
    "usb_storage"
    "usbhid"
    "sd_mod"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/bf3267e7-ec24-49f7-8906-41ba09112aed";
    fsType = "btrfs";
    options = [
      "subvol=root"
      "compress=zstd:3"
    ];
  };

  fileSystems."/home" = {
    device = "/dev/disk/by-uuid/bf3267e7-ec24-49f7-8906-41ba09112aed";
    fsType = "btrfs";
    options = [
      "subvol=home"
      "compress=zstd:3"
    ];
  };

  fileSystems."/nix" = {
    device = "/dev/disk/by-uuid/bf3267e7-ec24-49f7-8906-41ba09112aed";
    fsType = "btrfs";
    options = [
      "subvol=nix"
      "compress=zstd:5"
      "noatime"
    ];
  };

  fileSystems."/mnt/data" = {
    device = "/dev/disk/by-uuid/a052ecde-955e-4332-8e50-7f985f1cdd16";
    fsType = "btrfs";
    options = [ "compress=zstd:5" ];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/6F14-6813";
    fsType = "vfat";
    options = [
      "fmask=0022"
      "dmask=0022"
    ];
  };

  swapDevices = [ ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
