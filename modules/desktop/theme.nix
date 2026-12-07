{ self, inputs, ... }: { 
  flake.modules.nixos.theme = { pkgs, ... }: {
  
    imports = [ inputs.stylix.nixosModules.stylix ];

    stylix = {
      enable = true;
        autoEnable = true; 
        polarity = "dark";
        base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-macchiato.yaml";
         cursor = {
           name = "Adwaita";
           package = pkgs.adwaita-icon-theme;
           size = 32;
         };
        fonts = {
          serif = {
            package = pkgs.jetbrains-mono;
            name = "JetBrains Mono";
          };
          sansSerif = {
            package = pkgs.jetbrains-mono;
            name = "JetBrains Mono";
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
      };
    };
}
