{config, ...}: {
  # sops.secrets."synthing-pass" = {};

  services = {
    syncthing = {
      enable = true;

      # guiCredentials = {
      #   username = "sad1ee";
      #   passwordFile = config.sops.secrets."synthing-pass".path;
      # };

      settings.options = {
        listenAddresses = ["tcp4://0.0.0.0:22000"];
        globalAnnounceEnabled = false;
        localAnnounceEnabled = false;
        relaysEnabled = false;
        natEnabled = false;
        urAccepted = -1;
      };

      settings.devices = {
        framework13 = {
          name = "Framework 13";
          id = "NMRU24K-ZJIAYAH-6JERCV6-YOIFLTB-RVLUPDD-5F3YREC-WSK3E32-ZDBPRQV";
        };
        homeserver = {
          name = "Homeserver";
          id = "4V7Y2GJ-TI5HWZD-CSADDQX-NILQT2P-C36GPDJ-EK4SQWL-MBQRZ5S-FDIVCQT";
          addresses = ["tcp://10.40.0.10:22000"];
          autoAcceptFolders = true;
          introducer = true;
        };
        pixel9a = {
          name = "Pixel 9a";
          id = "CUPBZ3U-2CUJ5C2-OLIK6LY-BSKPTAW-CNCARMT-QM7RFC5-EBJ56UF-EF34OAO";
          addresses = ["tcp://pixel9a.trusted.internal:22000"];
        };
      };

      settings.folders = {
        obsidian = {
          label = "Obsidian";
          id = "s9nnr-paboe";
          devices = [
            "homeserver"
            "pixel9a"
          ];
          path = "${config.home.homeDirectory}/sync/obsidian";
          ignorePatterns = [
            "**/.workspace.json"
            "**/workspace-mobile.json"
            "**/workspaces.json"
          ];
          versioning.type = "trashcan";
          versioning.params.keep = "10";
        };
      };
    };
  };
}
