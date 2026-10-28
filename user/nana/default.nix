{
  pkgs,
  ...
}:
{
  users.users.nana = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "dialout"
      "kvm"
      "wheel"
    ];
  };
}
