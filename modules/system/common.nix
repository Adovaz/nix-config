{ self, ... }:
let
  inherit (builtins) attrValues;
in
{
  flake.modules.nixos.common = { ... }: {
    imports = builtins.attrValues {
      inherit (self.modules.nixos)
        nix
        nixpkgs
        zram
        locale
        printing
        security
        sound
        keymap
        ;
    };
    services.sysc-greet = {
      enable = true;
      compositor = "sway";
    };

    programs.nix-ld.enable = true;
  };
}
