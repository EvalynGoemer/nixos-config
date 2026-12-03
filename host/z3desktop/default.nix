_: {
  imports = [ ./hardware-configuration.nix ];

  boot.loader.limine.secureBoot.enable = true;

  system.stateVersion = "26.05";
}
