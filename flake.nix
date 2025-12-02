{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/release-25.11";

    impermanence.url = "github:nix-community/impermanence";
    nixos-hardware.url = "github:NixOS/nixos-hardware";
    import-tree.url = "github:vic/import-tree";

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs: {
    nixosConfigurations.pi = inputs.nixpkgs.lib.nixosSystem {
      modules = [ (inputs.import-tree ./modules) ];
      specialArgs = { inherit inputs; };
    };
  };
}
