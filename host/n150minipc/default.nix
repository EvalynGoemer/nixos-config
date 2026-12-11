{
  pkgs,
  ...
}:
{
  imports = [ ./hardware-configuration.nix ];

  hardware = {
    enableRedistributableFirmware = true;
    firmware = [ pkgs.linux-firmware ];
    graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-ocl
        vpl-gpu-rt
        intel-media-driver
        intel-vaapi-driver
        libva-vdpau-driver
        intel-compute-runtime
      ];
    };
  };

  services.jellyfin = {
    enable = true;
    openFirewall = true;

    hardwareAcceleration = {
      enable = true;
      type = "qsv";
      device = "/dev/dri/by-path/pci-0000:00:02.0-render";
    };

    transcoding = {
      enableHardwareEncoding = true;
      enableIntelLowPowerEncoding = true;
    };
  };

  nixpkgs.config.allowUnfreePackages = [
    "intel-ocl"
  ];

  boot.loader.limine.secureBoot.enable = true;

  system.stateVersion = "26.11";
}
