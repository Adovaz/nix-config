{
  flake.modules.nixos.printing = { pkgs, ... }: {
    environment.systemPackages = [
        pkgs.system-config-printer
        pkgs.simple-scan
    ];

    services.printing = {
      enable = true;
      drivers = [
        pkgs.cups-filters
        pkgs.cups-browsed
        pkgs.epson-escpr
        pkgs.epson-escpr2
      ];
    };

    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };
  };
}
