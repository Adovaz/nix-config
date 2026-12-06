{
  flake.modules.nixos.locale = { ... }: { 

  i18n.defaultLocale = "en_NZ.UTF-8";
  time.timeZone = "Pacific/Auckland";
  };
}