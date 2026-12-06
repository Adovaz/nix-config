{
  flake.modules.homeManager.productivity = { pkgs, ... }: {
    environment.systemPackages = {
      inherit (pkgs)
        gimp
        jabref
        gnome-online-accounts-gtk
        gnome-keyring
        google-chrome
        libreoffice-qt
        hunspell
        hunspellDicts.en_AU-large
        geary
        texliveFull
        zoom-us
        ;
    };
}
