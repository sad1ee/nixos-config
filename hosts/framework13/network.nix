{config, ...}: {
  sops.secrets."wifi-home-trusted" = {};
  sops.secrets."wg-private-key" = {};
  networking.firewall.allowedTCPPorts = [22000]; # syncthing

  networking.hostName = "framework13";
  networking.networkmanager = {
    enable = true;
    ensureProfiles.environmentFiles = [config.sops.secrets."wifi-home-trusted".path];
    ensureProfiles.profiles = {
      home-trusted = {
        connection = {
          id = "$HOME_TRUSTED_SSID";
          type = "wifi";
        };
        wifi = {
          mode = "infrastructure";
          ssid = "$HOME_TRUSTED_SSID";
        };
        wifi-security = {
          key-mgmt = "sae";
          psk = "$HOME_TRUSTED_PSK";
        };
        ipv4 = {
          method = "auto";
        };
        ipv6 = {
          addr-gen-mode = "stable-privacy";
          method = "auto";
        };
      };
      lan-trusted = {
        connection = {
          id = "Ethernet";
          type = "ethernet";
          autoconnect-priority = 100;
        };
        ethernet = {
          auto-negotiate = true;
        };
        ipv4 = {
          method = "auto";
        };
        ipv6 = {
          addr-gen-mode = "stable-privacy";
          method = "auto";
        };
      };
    };
  };

  networking.wg-quick.interfaces.wg0 = {
    address = ["10.255.0.3/32"];
    dns = ["10.255.0.1"];
    autostart = false;
    peers = [
      {
        publicKey = "JPJ0EKzRH+It6SirFHBMWO0z4vWBMiLB3Hjple3uAlc=";
        endpoint = "homelab.sad1ee.dev:13000";
        allowedIPs = [
          "10.0.0.0/8"
          "172.16.0.0/12"
          "192.168.0.0/16"
          "::0"
        ];
        persistentKeepalive = 25;
      }
    ];
    privateKeyFile = config.sops.secrets."wg-private-key".path;
  };
}
