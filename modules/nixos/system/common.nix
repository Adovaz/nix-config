{ self, ... }:
let
  inherit (builtins) attrValues;
in
{
  flake.modules.nixos.common = { ... }: {
    imports = attrValues {
      inherit (self.modules.nixos)
        nix
        nixpkgs
        zram
        ;
    };

    programs.nix-ld.enable = true;
  };
}
