[![pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit)](https://github.com/pre-commit/pre-commit)

# Create age key from ssh

Create age dir: `mkdir -p ~/.config/sops/age`

Private key gen:
`nix-shell -p ssh-to-age --run "ssh-to-age -private-key -i ~/.ssh/id_ed25519 > ~/.config/sops/age/keys.txt"`

Get age public key:
`nix-shell -p ssh-to-age --run "ssh-to-age < ~/.ssh/id_ed25519.pub"`

Open a new sops file: `sops secrets/default.yaml"`

Updating the file for a new host in .sops.nix:
`sops updatekeys secrets/default.yaml`
