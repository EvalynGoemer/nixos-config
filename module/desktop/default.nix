{
  inputs,
  pkgs,
  ...
}:
{
  services = {
    desktopManager.plasma6.enable = true;
    displayManager.plasma-login-manager.enable = true;
  };

  environment = {
    plasma6.excludePackages = with pkgs.kdePackages; [
      discover
      okular
      qrca
      elisa
    ];

    systemPackages = with pkgs; [
      tesseract # ocr for spectacle
      discord
      waypipe
      ffmpeg
      yt-dlp
      vlc
    ];
  };

  nixpkgs.overlays = [
    (final: prev: {
      kdePackages = prev.kdePackages.overrideScope (
        kdeFinal: kdePrev: {
          spectacle = kdePrev.spectacle.override {
            tesseractLanguages = [ "eng" ];
          };
        }
      );
    })
  ];

  programs.kde-pim.enable = false;

  programs.firefox = {
    enable = true;
    policies = {
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          installation_mode = "force_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
        };
        "sponsorBlocker@ajay.app" = {
          installation_mode = "force_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/sponsorblock/latest.xpi";
        };
      };
    };
  };

  hardware = {
    bluetooth.enable = true;
    graphics.enable = true;
  };

  nixpkgs.config.allowUnfreePackages = [
    "discord"
    "discord-unwrapped"
  ];
}
