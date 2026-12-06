{
  flake.modules.homeManager.productivity = { pkgs, ... }: {
    home.packages = builtins.attrValues {
      inherit (pkgs)
        gimp
        jabref
        gnome-online-accounts-gtk
        gnome-keyring
        google-chrome
        libreoffice-qt
        hunspell
        geary
        texliveFull
        zoom-us
        ;
      inherit (pkgs.hunspellDicts)
        en_AU-large
        ;
    };
    services.syncthing.enable = true;
    programs.firefox.enable = true;
  };
}
