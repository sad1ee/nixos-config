{config, ...}: {
  sops.defaultSopsFile = ../../secrets/default.yaml;
  sops.defaultSopsFormat = "yaml";
  sops.age.keyFile = "${config.users.users.sad1ee.home}/.config/sops/age/keys.txt";
}
