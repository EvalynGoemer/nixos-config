_: {
  imports = [ ./hardware-configuration.nix ];

  networking = {
    useDHCP = false;
    defaultGateway = "10.22.22.1";
    nameservers = [ "10.22.22.1" ];

    /*nixfmt:disable*/
    interfaces.enp1s0 = {
      useDHCP = false;
      ipv4.addresses = [{
        address = "10.22.22.2";
        prefixLength = 24;
      }];
      ipv6.addresses = [{
        address = "2600:1700:1d10:ce60::2";
        prefixLength = 64;
      }];
    };
    /*nixfmt:enable*/

    # http(s) + matrix
    firewall = {
      allowedTCPPorts = [
        80
        443
        8448
      ];
      allowedUDPPorts = [ 443 ];
    };
  };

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
  boot.kernel.sysctl."net.ipv6.conf.enp1s0.autoconf" = 0;

  system.stateVersion = "26.11";
}
