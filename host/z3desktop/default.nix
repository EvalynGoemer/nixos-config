_: {
  imports = [ ./hardware-configuration.nix ];

  boot.tmp.useTmpfs = true;
  boot.loader.limine.secureBoot.enable = true;

  system.stateVersion = "26.05";
}
