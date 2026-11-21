{
  description = "foxtop nix config";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

  inputs.home-manager.url = "github:nix-community/home-manager";
  inputs.home-manager.inputs.nixpkgs.follows = "nixpkgs";

  inputs.sysc-greet.url = "github:Nomadcxx/sysc-greet";
  inputs.sysc-greet.inputs.nixpkgs.follows = "nixpkgs";

  inputs.spicetify-nix.url = "github:Gerg-L/spicetify-nix";
  inputs.spicetify-nix.inputs.nixpkgs.follows = "nixpkgs";


  inputs.stylix.url = "github:nix-community/stylix";
  inputs.stylix.inputs.nixpkgs.follows = "nixpkgs";

  outputs =
    inputs@{ nixpkgs, sysc-greet, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      nixosConfigurations.foxtop = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./configuration.nix
          sysc-greet.nixosModules.default
        ];
      };
    };
}
