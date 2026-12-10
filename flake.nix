{
  description = "alviss's machines";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";   # same nixpkgs for both
    };
    nixvim = {
      # url = "github:nix-community/nixvim";
      # If you are not running an unstable channel of nixpkgs, select the corresponding branch of Nixvim.
      url = "github:nix-community/nixvim/nixos-26.11";
    };
  };

  outputs = { self, nixpkgs, home-manager, nixvim, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./nixos/machine1.nix
        home-manager.nixosModules.home-manager
        {
	
	  home-manager.extraSpecialArgs = { inherit inputs; };
          # make `nix shell nixpkgs#foo` use the same nixpkgs as your system
          nix.registry.nixpkgs.flake = nixpkgs;
        }
      ];
    };
  };
}
