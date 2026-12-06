{
  self,
  ...
}:
{
  flake.modules.nixos.sway = { pkgs, config, ... }: {
    # Sway
    programs.sway = {
      enable = true;
      wrapperFeatures.gtk = true;
    };

    environment.systemPackages = builtins.attrValues {
      inherit (pkgs)
        adwaita-icon-theme
        papirus-icon-theme
        wl-clipboard
        autotiling
        font-awesome
        noto-fonts-color-emoji
        ;
      inherit (pkgs.nerd-fonts)
        jetbrains-mono
        ;
    };

    # fonts.packages = builtins.attrValues {
    #  inherit (pkgs)
    #     nerd-fonts.jetbrains-mono
    #     font-awesome
    #     noto-fonts-color-emoji
    #     ;
    # };

    # Screensharing
    xdg.portal = {
      enable = true;
      wlr.enable = true;
      wlr.settings = {
        screencast = {
          chooser_type = "dmenu";
          chooser_cmd = "${pkgs.rofi}/bin/rofi -dmenu -theme ~/.config/rofi/launchers/dmenu.rasi -p 'Select monitor'";
        };
      };
    };

    programs.thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin # Requires an Archive manager like file-roller, ark, etc
        thunar-volman
      ];
    };

    services.udisks2.enable = true;

    home-manager.sharedModules = [ self.modules.homeManager.sway ];
  };
}
