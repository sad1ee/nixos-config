{
  config,
  pkgs,
  ...
}: {
  sops.secrets."smb-credentials" = {};

  # Allow unbased pkgs and activate flakes
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Basic System
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 10;
  };
  boot.loader.efi.canTouchEfiVariables = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };
  hardware.fw-fanctrl.enable = true;

  # Desktop & Basic apps
  fonts = {
    enableDefaultPackages = true;
    fontconfig.enable = true;
    fontDir.enable = true;
  };
  virtualisation.docker = {
    enable = true;
    enableOnBoot = false;
  };
  environment.pathsToLink = ["/share/zsh"]; # allows zsh autocompletion
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };
  programs.zsh.enable = true;
  programs.niri.enable = true;
  programs.niri.useNautilus = true;
  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };
  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      keyboard = {
        layout = "de";
      };
    };
  };
  services.fwupd.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Nautilus fixes
  services.gvfs.enable = true;

  # Mount homeserver share
  environment.systemPackages = [pkgs.cifs-utils];
  fileSystems."/mnt/share" = {
    device = "//10.40.0.10/Share";
    fsType = "cifs";
    options = let
      automount_opts =
        "x-systemd.automount"
        + ",noauto"
        + ",x-systemd.idle-timeout=60"
        + ",x-systemd.device-timeout=5s"
        + ",x-systemd.mount-timeout=5s"
        + ",user"
        + ",users";

      credentialsFile = config.sops.secrets."smb-credentials".path;
    in [
      (
        "${automount_opts}"
        + ",credentials=${credentialsFile}"
        + ",uid=${toString config.users.users.sad1ee.uid}"
        + ",gid=${toString config.users.groups.users.gid}"
        + ",file_mode=0600,dir_mode=0700"
      )
    ];
  };

  # User
  users.users.sad1ee = {
    isNormalUser = true;
    home = "/home/sad1ee";
    description = "sad1ee";
    uid = 1000;
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker"
    ];
    shell = pkgs.zsh;
  };
  users.groups.users = {
    gid = 100;
    members = [
      "sad1ee"
    ];
  };
  security.sudo.wheelNeedsPassword = false;

  # Time, Locale & Keymaps
  time.timeZone = "Europe/Berlin";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };
  services.xserver.xkb = {
    layout = "de";
    variant = "nodeadkeys";
    # options = "caps:swapescape";
  };
  console.keyMap = "de"; # "de-latin1-nodeadkeys";
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = ["*"];
      settings = {
        main = {
          capslock = "overload(altgr,esc)";
          esc = "capslock";
        };
      };
    };
  };

  # Garbage Colletor Automizaiton & Storage optimizations
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };
  nix.settings.auto-optimise-store = true;
}
