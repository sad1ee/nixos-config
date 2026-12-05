# NixOS Config

My NixOS Configuration for my Framework13 Laptop Workstation. There will be
changes to make it more modular in the future.

## Usage

`sudo nixos-rebuild switch --flake .`

### SOPS: Create Age Key from an Ssh Key

_Note: An SSH private key is required._

1. Create the age dir: `mkdir -p ~/.config/sops/age`
2. Generate the age privatekey :
   `nix-shell -p ssh-to-age --run "ssh-to-age -private-key -i ~/.ssh/id_ed25519 > ~/.config/sops/age/keys.txt"`
3. Get the age publickey:
   `nix-shell -p ssh-to-age --run "ssh-to-age < ~/.ssh/id_ed25519.pub"`
4. Open a sops file: `sops secrets/default.yaml"`
5. Add the new host-based pubkey to the .sops.yaml
6. Update the secrets file(s) with your new pubkey:
   `sops updatekeys secrets/default.yaml`

## Technologies

- [nix-flakes](https://nix.dev/concepts/flakes.html) and
  [home-manager](https://github.com/nix-community/home-manager).
- Secret Managment: [sops-nix](https://github.com/Mic92/sops-nix) and
  [SOPS](https://github.com/getsops/sops)
- [![Pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit)](https://github.com/pre-commit/pre-commit)
  and
  [![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-%23FE5196?logo=conventionalcommits&logoColor=white)](https://conventionalcommits.org)
