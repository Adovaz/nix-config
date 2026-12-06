{
  flake.modules.homeManager.develop = { pkgs, ... }: {
    environment.systemPackages = {
      inherit (pkgs)
        vscode
        nixd
        nixfmt
        gnome-boxes
        ;
    };
}
