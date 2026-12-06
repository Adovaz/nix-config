{ self, inputs, ... }: {
  flake.modules.nixos.foxbook =
    {
      lib,
      config,
      ...
    }:
    {
      imports =
        builtins.attrValues {
          inherit (self.modules.nixos)
            boot
            avery
            sway
            theme
            games
            common
            home-manager
            ;
        } ++ [
          inputs.sysc-greet.nixosModules.default
        ];

      home-manager.users.avery = self.modules.homeManager.avery;

      powerManagement.enable = true;
      hardware.facter.reportPath = ./facter.json;

      networking.hostName = "foxbook";
      networking.networkmanager.enable = true;
    };
}
