{
  config,
  lib,
  pkgs,
  ...
}:
let
  zfsCompatibleKernelPackages = lib.filterAttrs (
    name: kernelPackages:
    (builtins.match "linux_[0-9]+_[0-9]+" name) != null
    && (builtins.tryEval kernelPackages).success
    && (!kernelPackages.${config.boot.zfs.package.kernelModuleAttribute}.meta.broken)
  ) pkgs.linuxKernel.packages;
  latestZfsKernelPackage = lib.last (
    lib.sort (a: b: (lib.versionOlder a.kernel.version b.kernel.version)) (
      builtins.attrValues zfsCompatibleKernelPackages
    )
  );
in
{
  imports = [ ./hardware-configuration.nix ];

  boot = {
    kernelPackages = latestZfsKernelPackage;
    supportedFilesystems = [ "zfs" ];
    zfs.extraPools = [ "zfs" ];
    kernel.sysctl."net.ipv6.conf.enp2s0.autoconf" = 0;
    loader.limine.secureBoot.enable = false;
  };

  environment.systemPackages = with pkgs; [
    copyparty-most
  ];

  networking = {
    useDHCP = false;
    defaultGateway = "192.168.1.254";
    nameservers = [
      "1.1.1.1"
      "8.8.8.8"
    ];

    /*nixfmt:disable*/
    interfaces.enp2s0 = {
      useDHCP = false;
      ipv4.addresses = [{
        address = "192.168.1.69";
        prefixLength = 24;
      }];
      ipv6.addresses = [{
        address = "2600:1700:1950:7530::69";
        prefixLength = 64;
      }];
    };
    /*nixfmt:enable*/

    # http(s)
    firewall = {
      allowedTCPPorts = [
        80
        443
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
    policy.extraBots = [
      {
        name = "allow discord";
        action = "ALLOW";
        remote_addresses_url = "https://cdn.discordapp.com/ipranges/discord.json";
      }
    ];
  };

  # copyparty
  systemd.services.copyparty = {
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      Type = "simple";
      User = "copyparty";
      Group = "copyparty";
      StateDirectory = "copyparty";
      Environment = [ "XDG_CONFIG_HOME=/var/lib/copyparty" ];
      WorkingDirectory = "/mnt/zfs/copyparty";
      LoadCredential = [ "conf:/srv/copyparty/copyparty.config" ];
      ExecStart = "${pkgs.copyparty}/bin/copyparty -c %d/conf";
      Restart = "on-failure";
      RestartSec = "5s";
    };
  };

  users.users.copyparty = {
    isSystemUser = true;
    group = "copyparty";
  };
  users.groups.copyparty = { };

  # forgejo
  services.forgejo = {
    enable = true;
    user = "git";
    group = "git";
    package = pkgs.forgejo;

    database = {
      type = "sqlite3";
      path = "/var/lib/forgejo/db/forgejo.db";
    };

    lfs = {
      enable = true;
      contentDir = "/mnt/zfs/gitlfs";
    };

    settings = {
      DEFAULT.APP_NAME = "Evalyn's Git Server";

      server = {
        APP_DATA_PATH = "/var/lib/forgejo/data";
        DOMAIN = "git.evalyngoemer.com";
        ROOT_URL = "https://git.evalyngoemer.com/";
        HTTP_PORT = 4000;
        SSH_PORT = 22;
      };

      service = {
        DISABLE_REGISTRATION = false;
        REGISTER_EMAIL_CONFIRM = true;
        DEFAULT_KEEP_EMAIL_PRIVATE = true;
        EMAIL_DOMAIN_BLOCK_DISPOSABLE = true;
        DEFAULT_ALLOW_CREATE_ORGANIZATION = true;
        ENABLE_CAPTCHA = true;
        CAPTCHA_TYPE = "cfturnstile";
        CF_TURNSTILE_SITEKEY = "0x4AAAAAACS4w_YAd8_p3Btq";
      };

      mailer = {
        ENABLED = true;
        USER = "noreply@evalyngoemer.com";
        FROM = "noreply@evalyngoemer.com";
        PROTOCOL = "smtps";
        SMTP_ADDR = "us1.workspace.org";
        SMTP_PORT = 465;
      };

      repository = lib.mkForce {
        ROOT = "/mnt/zfs/git";
        MAX_CREATION_LIMIT = 25;
      };

      storage = {
        STORAGE_TYPE = "local";
        PATH = "/mnt/zfs/gitstorage";
      };

      security.PASSWORD_HASH_ALGO = "argon2";
      quota.ENABLED = true;
      actions.ENABLED = false;
      "quota.default".TOTAL = "10G";
      "git.timeout".MIGRATE = 6000;
    };

    secrets = {
      mailer.PASSWD = "/srv/forgejo/smtp-password";
      service.CF_TURNSTILE_SECRET = "/srv/forgejo/turnstyle-secret";
    };
  };

  users.users.git = {
    isSystemUser = true;
    useDefaultShell = true;
    group = "git";
    home = config.services.forgejo.stateDir;
  };
  users.groups.git = { };

  # crontab
  services.cron = {
    enable = true;
    systemCronJobs = [
      "PATH=${
        pkgs.lib.makeBinPath [
          pkgs.zfs
          pkgs.smartmontools
          pkgs.jq
          pkgs.curl
          pkgs.gnugrep
          pkgs.coreutils
        ]
      }"
      "0 *  * * * root /opt/scripts/zfs-discord-alert.sh >/dev/null 2>&1"
      "0 *  * * * root /opt/scripts/smart-discord-alert.sh >/dev/null 2>&1"
      "0 0  * * 0 root /opt/scripts/zfs-discord-alert.sh --all >/dev/null 2>&1"
      "0 1  * * 0 root /opt/scripts/smart-discord-alert.sh --all >/dev/null 2>&1"
    ];
  };

  networking.hostId = "d7c14e58";
  system.stateVersion = "26.11";
}
