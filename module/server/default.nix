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
    hwRender = true;
    extraConfig = ''
      font-size=13
      font-name=JetBrainsMono Nerd Font
    '';
  };

  hardware.graphics.enable = true;
}
