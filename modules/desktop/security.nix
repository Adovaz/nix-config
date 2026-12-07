{
  flake.modules.nixos.security = { ... }: {
    # Security and polkit
    security.polkit.enable = true;
    security.soteria.enable = true;
    services.gnome.gnome-keyring.enable = true;
    security.pam.services = {
      swaylock.enableGnomeKeyring = true;
    };
    services.gnome.gnome-online-accounts.enable = true;
    services.accounts-daemon.enable = true;
  };
}