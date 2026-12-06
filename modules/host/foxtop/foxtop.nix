{ self, inputs, ... }: {
  flake.modules.nixos.foxtop =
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

      networking.hostName = "foxtop";
      networking.networkmanager.enable = true;

      boot.initrd.availableKernelModules = [
        "xhci_pci"
        "ahci"
        "nvme"
        "usbhid"
        "usb_storage"
      ];
      boot.initrd.kernelModules = [ ];
      boot.kernelModules = [ "kvm-intel" ];
      boot.extraModulePackages = [ ];

      fileSystems."/" = {
        device = "/dev/disk/by-uuid/22d40d04-c2bf-4977-b35c-6b578df83c10";
        fsType = "btrfs";
        options = [
          "subvol=@nixos"
          "compress=zstd"
        ];
      };

      fileSystems."/boot" = {
        device = "/dev/disk/by-uuid/FACC-4CA2";
        fsType = "vfat";
        options = [
          "fmask=0077"
          "dmask=0077"
        ];
      };

      fileSystems."/nix" = {
        device = "/dev/disk/by-uuid/22d40d04-c2bf-4977-b35c-6b578df83c10";
        fsType = "btrfs";
        options = [
          "subvol=@nix"
          "compress=zstd"
          "noatime"
        ];
      };

      fileSystems."/home" = {
        device = "/dev/disk/by-uuid/22d40d04-c2bf-4977-b35c-6b578df83c10";
        fsType = "btrfs";
        options = [
          "subvol=@home"
          "compress=zstd"
        ];
      };

      swapDevices = [ ];

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
      hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
    };
}
