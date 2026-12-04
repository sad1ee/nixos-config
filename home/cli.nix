{
  config,
  pkgs,
  ...
}: {
  home.file.".hushlogin".text = "";

  programs = {
    ripgrep.enable = true;
    fd.enable = true;
    fzf = {
      enable = true;
      enableZshIntegration = true;
      defaultOptions = [
        "--height ~90%"
        "--layout reverse"
        "--border"
      ];
    };
    tealdeer = {
      enable = true;
      enableAutoUpdates = true;
    };
    btop.enable = true;
    rbw = {
      enable = true;
      settings = {
        email = "sarah@local.lan";
        sso_id = "vaultwarden";
        base_url = "https://vaultwarden.sad1ee.dev";
        identity_url = null;
        ui_url = null;
        notifications_url = null;
        lock_timeout = 43200;
        sync_interval = 3600;
        pinentry = pkgs.pinentry-tty;
        client_cert_path = null;
      };
    };
    oh-my-posh = {
      enable = true;
      enableZshIntegration = true;
      configFile = "${config.home.homeDirectory}/.config/oh-my-posh/config.toml";
    };
    bat.enable = true;
    bat.config = {
      theme = "noctalia";
    };
    zoxide = {
      enable = true;
      enableZshIntegration = true;
    };
  };

  home.packages = with pkgs; [
    pinentry-tty # rbw
    wikiman
    ansible
    ansible-lint
    pre-commit
  ];
}
