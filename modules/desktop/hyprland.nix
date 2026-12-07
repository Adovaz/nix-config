{
  self,
  ...
}:
{
  flake.modules.nixos.hyprland = { pkgs, config, ... }: {
    # Hyprland
    programs.hyprland = {
      enable = true;
      withUWSM = true; # recommended for most users
      xwayland.enable = true; # Xwayland can be disabled.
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
        swaybg
        hyprlock
        hypridle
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
        fastfetch
        hyfetch
        wev
        btop
        wl-color-picker
        wiremix
        wifitui
        file-roller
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
