_: {
  imports = [ ./hardware-configuration.nix ];

  boot.loader.limine.secureBoot.enable = true;

  networking.extraHosts = ''
    192.168.1.69 git.evalyngoemer.com
    192.168.1.69 files.evalyngoemer.com
  '';

  services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTR{idVendor}=="03f0", ATTR{idProduct}=="2b17", GROUP="kvm", MODE="0660"
  '';

  system.stateVersion = "26.05";
}
