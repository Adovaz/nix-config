{
  inputs,
  lib,
  ...
}:
{
  flake.modules.nixos.home-manager = { ... }: {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    options = {
      home-manager.enabledUsers = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        default = null;
        description = "Set of users to enable home-manager for";
      };
    };

    config = {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
      };
    };
  };
}
