{
  flake.modules.homeManager.games = { pkgs, ... }: {
    programs.steam.enable = true;
  };
}
