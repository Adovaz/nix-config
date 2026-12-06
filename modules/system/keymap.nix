{
  flake.modules.nixos.keymap = { ... }: { 

  services.xserver.xkb.layout = "mi,us";
  services.xserver.xkb.options = "grp:alt_shift_toggle";
  };
}