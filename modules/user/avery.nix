{
  flake.modules.nixos.avery = { pkgs, ... }: {
    users.users.avery = {
      isNormalUser = true;
      description = "Avery Zavoda";
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
      initialPassword = "nixos";

      shell = pkgs.fish;
    };

    programs.fish.enable = true;
  };
}
