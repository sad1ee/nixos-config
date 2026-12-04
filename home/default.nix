{
  imports = [
    # ./sops-setup.nix
    ./common.nix
    ./zsh.nix
    ./syncthing.nix
    ./git.nix
    # ./lazyvim.nix
    ./neovim.nix
    ./fastfetch.nix
    ./lsd.nix
    ./kitty.nix
    ./tmux.nix
    ./cli.nix
    ./thunderbird.nix
    ./firefox.nix
    ./openssh.nix
    ./discord.nix
    ./theme.nix
    ./niri.nix
    ./mime.nix
    ./chromium.nix
  ];

  home.stateVersion = "26.05";
}
