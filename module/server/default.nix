{
  inputs,
  pkgs,
  ...
}:
{
  networking.firewall.allowedTCPPorts = [ 22 ];

  services.fail2ban.enable = true;

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "prohibit-password";
      PasswordAuthentication = false;
    };
  };

  fonts.packages = [
    pkgs.nerd-fonts.jetbrains-mono
  ];

  services.kmscon = {
    enable = true;
    config = {
      font-size = 13;
      font-name = "JetBrainsMono Nerd Font";
      hwaccel = true;
    };
  };

  hardware.graphics.enable = true;
}
