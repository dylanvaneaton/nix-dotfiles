{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    manualpkgs = {
      url = "path:/home/dylan/manualnixpkgs";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    { self, nixpkgs, manualpkgs, ... }@inputs:
    {
      # Unfree-enabled package set, used by `nix shell nixpkgs#foo`
      legacyPackages.x86_64-linux = import nixpkgs {
        system = "x86_64-linux";
        config.allowUnfree = true;
        overlays = [ manualpkgs.overlays.default ];
      };


      nixosConfigurations = {
        rogtop = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            {
              nixpkgs.overlays = [ manualpkgs.overlays.default ];

              # Make `unfree#...` in the CLI resolve to this flake
              nix.registry.unfree.flake = self;
            }
            ./configuration.nix
            ./rogtop.nix
          ];
        };
        thinkpad = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            {
              nixpkgs.overlays = [ manualpkgs.overlays.default ];

              # Make `unfree#...` in the CLI resolve to this flake
              nix.registry.unfree.flake = self;
            }
            ./configuration.nix
            ./thinkpad.nix
          ];
        };
      };
    };
}
