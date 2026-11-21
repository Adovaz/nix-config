{ inputs, pkgs, ... }: {
  imports = [ inputs.stylix.nixosModules.stylix ];

  stylix.enable = true;
  stylix.autoEnable = true;
  stylix.base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-macchiato.yaml";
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
  # stylix.fonts = {
  #   serif = {
  #     package = pkgs.nerd-fonts.jetbrains-mono;
  #     name = "JetBrains Mono Nerd Font";
  #   };

  #   sansSerif = {
  #     package = pkgs.nerd-fonts.jetbrains-mono;
  #     name = "JetBrains Mono Nerd Font";
  #   };

  #   monospace = {
  #     package = pkgs.nerd-fonts.jetbrains-mono;
  #     name = "JetBrains Mono Nerd Font";
  #   };

  #   emoji = {
  #     package = pkgs.noto-fonts-color-emoji;
  #     name = "Noto Color Emoji";
  #   };
  # };
}
