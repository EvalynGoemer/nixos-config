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
    device = "/dev/disk/by-uuid/32de8500-398e-4808-a4b5-84e53fbcfb5b";
    fsType = "btrfs";
    options = [
      "subvol=root"
      "compress=zstd:3"
    ];
  };

  fileSystems."/home" = {
    device = "/dev/disk/by-uuid/32de8500-398e-4808-a4b5-84e53fbcfb5b";
    fsType = "btrfs";
    options = [
      "subvol=home"
      "compress=zstd:3"
    ];
  };

  fileSystems."/nix" = {
    device = "/dev/disk/by-uuid/32de8500-398e-4808-a4b5-84e53fbcfb5b";
    fsType = "btrfs";
    options = [
      "subvol=nix"
      "compress=zstd:5"
      "noatime"
    ];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/7DAC-7ABF";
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
