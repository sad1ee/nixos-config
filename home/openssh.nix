{config, ...}: {
  programs.ssh.enable = true;
  programs.ssh.enableDefaultConfig = false;
  programs.ssh.settings = {
    "Host *" = {
      # IdentityFile = "${config.home.homeDirectory}/.ssh/id_ed25519"
      IdentitiesOnly = true;

      PreferredAuthentications = "publickey";
      PubkeyAuthentication = true;
      PasswordAuthentication = true;
      KbdInteractiveAuthentication = false;

      StrictHostKeyChecking = "ask";
      HashKnownHosts = false;
      UserKnownHostsFile = "${config.home.homeDirectory}/.ssh/known_hosts";

      ConnectTimeout = 3;
      ConnectionAttempts = 3;
      ServerAliveInterval = 60;
      ServerAliveCountMax = 3;

      AddressFamily = "any";
      Compression = false;

      ForwardAgent = false;
      AddKeysToAgent = "no";
      ForwardX11 = false;
      ForwardX11Trusted = false;

      ControlMaster = "no";
    };

    "Host github.com" = {
      IdentityFile = "${config.home.homeDirectory}/.ssh/sad1ee.pub";
    };

    "Host homeserver" = {
      HostName = "10.40.0.10";
      Port = 22;
      User = "user";
      IdentityFile = "${config.home.homeDirectory}/.ssh/personal.pub";
    };

    "Host opnsense" = {
      HostName = "10.99.0.1";
      Port = 22;
      User = "sarah";
      IdentityFile = "${config.home.homeDirectory}/.ssh/personal.pub";
    };
  };
}
