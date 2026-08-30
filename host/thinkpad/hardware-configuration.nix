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
    "ehci_pci"
    "xhci_pci"
    "ahci"
    "usb_storage"
    "sd_mod"
    "rtsx_pci_sdmmc"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/3396a79e-ebdc-4c07-9fd5-5643c6442000";
    fsType = "btrfs";
    options = [
      "compress=zstd:3"
      "noatime"
      "subvol=root"
    ];
  };

  fileSystems."/nix" = {
    device = "/dev/disk/by-uuid/3396a79e-ebdc-4c07-9fd5-5643c6442000";
    fsType = "btrfs";
    options = [
      "compress=zstd:3"
      "noatime"
      "subvol=nix"
    ];
  };

  fileSystems."/home" = {
    device = "/dev/disk/by-uuid/3396a79e-ebdc-4c07-9fd5-5643c6442000";
    fsType = "btrfs";
    options = [
      "compress=zstd:3"
      "noatime"
      "subvol=home"
    ];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/12CE-A600";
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
