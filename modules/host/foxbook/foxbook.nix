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
            hyprland
            sway
            theme
            common
            home-manager
            ;
        }
        ++ [
          inputs.sysc-greet.nixosModules.default
        ];

      home-manager.users.avery = self.modules.homeManager.avery;

      powerManagement.enable = true;
      hardware.facter.reportPath = ./facter.json;

      networking.hostName = "foxbook";
      networking.networkmanager.enable = true;

      services.logind.settings.Login = {
        HandleLidSwitch = "suspend";
        HandleLidSwitchExternalPower = "suspend";
        HandleLidSwitchDocked = "suspend";
      };

      powerManagement.powertop.enable = true;

      boot.initrd.availableKernelModules = [
        "xhci_pci"
        "thunderbolt"
        "vmd"
        "nvme"
        "usb_storage"
        "sd_mod"
      ];
      boot.initrd.kernelModules = [ ];
      boot.kernelModules = [ "kvm-intel" ];
      boot.extraModulePackages = [ ];

      fileSystems."/" = {
        device = "/dev/disk/by-uuid/2c3afde5-3544-49f4-891d-a07b31e689d5";
        fsType = "btrfs";
      };

      fileSystems."/home" = {
        device = "/dev/disk/by-uuid/2c3afde5-3544-49f4-891d-a07b31e689d5";
        fsType = "btrfs";
        options = [ "subvol=home" ];
      };

      fileSystems."/nix" = {
        device = "/dev/disk/by-uuid/2c3afde5-3544-49f4-891d-a07b31e689d5";
        fsType = "btrfs";
        options = [ "subvol=nix" ];
      };

      fileSystems."/boot" = {
        device = "/dev/disk/by-uuid/5225-B846";
        fsType = "vfat";
        options = [
          "fmask=0077"
          "dmask=0077"
        ];
      };

      swapDevices = [
        { device = "/dev/disk/by-uuid/e4c97a4c-b157-44b1-94e0-8bcade2e710b"; }
      ];

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
      hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
    };
}
