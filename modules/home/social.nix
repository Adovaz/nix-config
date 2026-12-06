{
  flake.modules.homeManager.social = { pkgs, ... }: {
    environment.systemPackages = {
      inherit (pkgs)
        signal-desktop
        stremio-linux-shell
        vesktop
        ;
    };
}
