{
  pkgs,
  ...
}:
{
  users.users.evalyn = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "dialout"
      "kvm"
      "wheel"
    ];
    openssh.authorizedKeys.keys = [
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIBnjxZVyC1/aShlEfRTYa6iGq/PCvHS439S2IadBIwVDAAAABHNzaDo= YubikeyA SSH"
    ];
  };
}
