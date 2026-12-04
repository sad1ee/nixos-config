{
  description = "Sad1ee's nix configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";
    nvf.url = "github:NotAShelf/nvf";
    nvf.inputs.nixpkgs.follows = "nixpkgs";
    # lazyvim.url = "github:pfassina/lazyvim-nix";
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    sops-nix,
    nvf,
    ...
  } @ inputs: {
    nixosConfigurations.framework13 = nixpkgs.lib.nixosSystem {
      modules = [
        ./hosts/framework13/default.nix
        sops-nix.nixosModules.sops
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.sad1ee = ./home/default.nix;
            backupFileExtension = "backup";
            extraSpecialArgs = {
              inherit nvf;
              # inherit lazyvim;
            };
          };
        }
      ];
    };
  };
}
