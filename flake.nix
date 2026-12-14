{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    { self, nixpkgs, ... }@inputs:
    {
      # Unfree-enabled package set, used by `nix shell nixpkgs#foo`
      legacyPackages.x86_64-linux = import nixpkgs {
        system = "x86_64-linux";
        config.allowUnfree = true;
      };


      nixosConfigurations = {
        rogtop = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            {
              # Make `unfree#...` in the CLI resolve to this flake
              nix.registry.unfree.flake = self;
            }
            ./configuration.nix
            ./machines/rogtop
          ];
        };
        thinkpad = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            {
              # Make `unfree#...` in the CLI resolve to this flake
              nix.registry.unfree.flake = self;
            }
            ./configuration.nix
            ./machines/thinkpad
          ];
        };
      };
    };
}
