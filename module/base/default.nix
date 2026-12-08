{
  pkgs,
  lib,
  ...
}:
{
  boot = {
    kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
    tmp.useTmpfs = lib.mkDefault true;
    loader = {
      efi.canTouchEfiVariables = true;

      limine = {
        enable = true;

        style = {
          wallpapers = [ ];
          backdrop = null;
        };
      };
    };
  };

  time.timeZone = "America/New_York";
  networking.networkmanager.enable = true;
  hardware.gpgSmartcards.enable = true;
  services.pcscd.enable = true;

  environment.systemPackages = with pkgs; [
    yubikey-manager
    fastfetch
    e2fsprogs
    libfido2
    pciutils
    usbutils
    openssh
    ripgrep
    sbctl
    micro
    btop
    htop
    tmux
    wget
    curl
    git
    fzf
  ];

  programs.zsh = {
    enable = true;
    ohMyZsh = {
      enable = true;
      plugins = [
        "git"
        "sudo"
      ];
      theme = "agnoster";
    };
  };

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  programs.fuse.enable = true;

  users.groups.shadow = { };
  systemd.tmpfiles.rules = [
    "z /etc/shadow 0640 root shadow -"
  ];

  security = {
    sudo.enable = false;
    polkit.enable = true; # run0

    wrappers = {
      fusermount3.setuid = lib.mkForce false;
      chsh.setuid = lib.mkForce false;
      mount.setuid = lib.mkForce false;
      umount.setuid = lib.mkForce false;
      pkexec.setuid = lib.mkForce false;
      su.setuid = lib.mkForce false;
      sg.setuid = lib.mkForce false;
      passwd.setuid = lib.mkForce false;
      newgrp.setuid = lib.mkForce false;
      newgidmap.setuid = lib.mkForce false;
      newuidmap.setuid = lib.mkForce false;
      unix_chkpwd = {
        group = lib.mkForce "shadow";
        setuid = lib.mkForce false;
        setgid = true;
      };
    };
  };

  zramSwap = {
    enable = true;
    memoryPercent = 100;
    priority = 1000;
  };
}
