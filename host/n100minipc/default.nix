_: {
  imports = [ ./hardware-configuration.nix ];

  # http(s) + matrix
  networking.firewall.allowedTCPPorts = [
    80
    443
    8448
  ];

  # caddy
  services.caddy = {
    enable = true;
    configFile = ./Caddyfile;
  };

  # anubis
  services.anubis.instances."" = {
    enable = true;
    settings = {
      TARGET = "http://localhost:3000";
      BIND_NETWORK = "tcp";
      BIND = ":2000";
      DIFFICULTY = 4;
    };
  };

  # rootless docker
  users.users.evalyn.linger = true;
  virtualisation.docker = {
    enable = false;
    rootless = {
      enable = true;
      setSocketVariable = true;
    };
  };

  boot.loader.limine.secureBoot.enable = true;

  system.stateVersion = "26.11";
}
