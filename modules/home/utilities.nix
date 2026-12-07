{
  flake.modules.homeManager.utilities= { pkgs, ... }: {
    home.packages = builtins.attrValues {
      inherit (pkgs)
        easyeffects
        simple-scan
        seahorse
        pwvucontrol
        qbittorrent
        btdu
        htop
        mtr
        wget
        curl
        killall
        usbutils
        ;
    };
  };
}    
