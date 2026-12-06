{
  flake.modules.homeManager.social = { pkgs, ... }: {
    home.packages = builtins.attrValues {
      inherit (pkgs)
        signal-desktop
        stremio-linux-shell
        vesktop
        ;
    };
  };
}
