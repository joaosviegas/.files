{
  description = "NixOS configuration for apaz and zen";

  inputs = {
    # Release you RUN. Bump this (and only this) to upgrade. Not the same as stateVersion.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { nixpkgs, ... }@inputs:
    let
      mk = name: nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [ ./common/configuration.nix ./machines/${name}/configuration.nix ];
      };
    in {
      nixosConfigurations = nixpkgs.lib.genAttrs [ "apaz" "zen" ] mk;
    };
}
