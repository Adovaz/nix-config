{ inputs, pkgs, ... }: {
  imports = [ inputs.stylix.nixosModules.stylix ];

  stylix.enable = true;
  stylix.autoEnable = true;
  stylix.polarity = "dark";
  stylix.base16Scheme = "${pkgs.base24-schemes}/share/themes/catppuccin-macchiato.yaml";
  stylix.fonts = {
    serif = {
      package = pkgs.jetbrains-mono;
      name = "JetBrains Mono";
    };

    sansSerif = {
      package = pkgs.jetbrains-mono;
      name = "JetBrains Mono ";
    };

    monospace = {
      package = pkgs.jetbrains-mono;
      name = "JetBrains Mono";
    };

    emoji = {
      package = pkgs.noto-fonts-color-emoji;
      name = "Noto Color Emoji";
    };
  };

  programs.dconf.profiles.user.databases = [{
    settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
  }];
}
