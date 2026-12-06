{ self, inputs, ... }:
let
  inherit (builtins) mapAttrs;

  mkHost =
    hostName: module:
    inputs.nixpkgs.lib.nixosSystem {
      modules = [
        module
        self.modules.nixos.common
        {
          networking.hostName = hostName;
          system.stateVersion = "26.11";
        }
      ];
    };

  mkHosts = hosts: mapAttrs (name: value: mkHost name value) hosts;
in
{
  flake.nixosConfigurations = mkHosts {
    foxtop = self.modules.nixos.foxtop;
    foxbook = self.modules.nixos.foxbook;
  };
}
