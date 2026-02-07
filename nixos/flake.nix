{
  description = "NixOS Configuration for apaz, parrot, and zen";

  # Inputs: external dependencies for your configuration
  inputs = {
    # NixOS official package repository (using stable 24.05)
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
    
    # Home Manager for managing user environment
    home-manager = {
      url = "github:nix-community/home-manager/release-24.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # Outputs: what this flake produces (your system configurations)
  outputs = { self, nixpkgs, home-manager, ... }@inputs: {
    # NixOS configurations for each machine
    nixosConfigurations = {
      
      # Desktop: apaz
      apaz = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./common/configuration.nix
          ./machines/apaz/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
          }
        ];
      };

      # Desktop: parrot
      parrot = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./common/configuration.nix
          ./machines/parrot/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
          }
        ];
      };

      # Laptop: zen
      zen = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./common/configuration.nix
          ./machines/zen/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
          }
        ];
      };
    };
  };
}
