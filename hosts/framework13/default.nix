{
  imports = [
    ./hardware-configuration.nix
    ./sops-setup.nix
    ./common.nix
    ./network.nix
  ];

  system.stateVersion = "26.05";
}
