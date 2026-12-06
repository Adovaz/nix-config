{
  flake.modules.homeManager.develop = { pkgs, ... }: {
    home.packages = builtins.attrValues {
      inherit (pkgs)
        vscode
        nixd
        nixfmt
        gnome-boxes
        ;
    };
    programs.git.enable = true;
  };
}
