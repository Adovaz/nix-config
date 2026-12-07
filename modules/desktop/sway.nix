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

    fonts.packages = builtins.attrValues {
      inherit (pkgs)
        font-awesome
        noto-fonts-color-emoji
        ;
      inherit (pkgs.nerd-fonts)
        jetbrains-mono
        ;
    };

    environment.systemPackages = builtins.attrValues {

      inherit (pkgs)
        catppuccin-papirus-folders
        adwaita-icon-theme
        micro
        mako
        catppuccin
        kitty
        rofi
        rofi-power-menu
        waybar
        grim
        slurp
        brightnessctl
        swayosd
        bluetui
        wev
        autotiling
        btop
        wl-color-picker
        wiremix
        wifitui
        file-roller
        fastfetch
        hyfetch
        ;
    };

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

  };
}
