{
  inputs,
  pkgs,
  ...
}:
{
  programs = {
    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      extraPackages = with pkgs; [
        kdePackages.breeze
      ];
      extraCompatPackages = with pkgs; [
        proton-ge-bin
      ];
    };
    gamemode.enable = true;
  };

  hardware.graphics.enable32Bit = true;

  environment.systemPackages = with pkgs; [
    prismlauncher
    steam-run
  ];

  nixpkgs.config.allowUnfreePackages = [
    "steam"
    "steam-unwrapped"
  ];
}
