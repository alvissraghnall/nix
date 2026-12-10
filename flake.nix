{
  description = "alviss's machines";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";   # same nixpkgs for both
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./nixos/machine1.nix
        home-manager.nixosModules.home-manager
        {
          # make `nix shell nixpkgs#foo` use the same nixpkgs as your system
          nix.registry.nixpkgs.flake = nixpkgs;
        }
      ];
    };
  };
}
