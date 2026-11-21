_: {
  imports = [ ./hardware-configuration.nix ];

  boot = {
    tmp.useTmpfs = true;
    loader.limine.secureBoot.enable = true;
  };

  networking.extraHosts = ''
    192.168.1.224 evalyngoemer.com
    192.168.1.224 www.evalyngoemer.com
    192.168.1.224 image.evalyngoemer.com
    192.168.1.224 bitwarden.evalyngoemer.com
    192.168.1.224 matrix.evalyngoemer.com
  '';

  system.stateVersion = "26.05";
}
