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
      hwaccel = true;
      font-size = 16;
      font-name = "JetBrainsMono Nerd Font";
    };
  };

  hardware.graphics.enable = true;
}
