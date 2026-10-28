_: {
  imports = [ ./hardware-configuration.nix ];

  boot.loader.limine.secureBoot.enable = true;

  networking.extraHosts = ''
    192.168.1.69 git.evalyngoemer.com
  '';

  system.stateVersion = "26.05";
}
