{
  flake.modules.nixos.nix = { ... }: { 
    nix = {
      settings.experimental-features = [
        "nix-command"
        "flakes"
      ];
      gc.automatic = true;
      optimise.automatic = true;
    };
  };
}