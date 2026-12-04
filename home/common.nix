{pkgs, ...}: {
  home.username = "sad1ee";
  home.homeDirectory = "/home/sad1ee";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    sops
    age
    obsidian
    bitwarden-desktop
    picard
    gimp
    krita
    libreoffice
    loupe
    vlc
    kdePackages.isoimagewriter
    nautilus
  ];
}
