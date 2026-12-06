_: {
  imports = [ ./hardware-configuration.nix ];

  boot.loader.limine.secureBoot.enable = true;

  services = {
    openssh = {
      enable = true;
      openFirewall = false;
      settings = {
        PermitRootLogin = "prohibit-password";
        PasswordAuthentication = false;
      };
    };

    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };
  };

  networking = {
    interfaces.enp10s0.wakeOnLan.enable = true;

    firewall = {
      enable = true;
      extraCommands = ''
        iptables -A nixos-fw -p tcp --dport 22 -s 10.22.22.0/24 -j nixos-fw-accept
        iptables -A nixos-fw -p tcp --dport 22 -s 10.66.66.0/24 -j nixos-fw-accept
      '';
      extraStopCommands = ''
        iptables -D nixos-fw -p tcp --dport 22 -s 10.22.22.0/24 -j nixos-fw-accept || true
        iptables -D nixos-fw -p tcp --dport 22 -s 10.66.66.0/24 -j nixos-fw-accept || true
      '';
    };
  };

  system.stateVersion = "26.05";
}
