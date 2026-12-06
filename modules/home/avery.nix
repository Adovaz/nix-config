{ self, ... }: {
  flake.modules.homeManager.avery = { pkgs, ... }: {

  home.username = "avery";
  home.homeDirectory = "/home/avery";

  programs.git.settings = {
    user.name = "Avery Zavoda";
    user.email = "avery@zavoda.nz";
    init.defaultBranch = "main";
  };

  imports = builtins.attrValues {
    inherit (self.modules.homeManager)
      develop
      productivity
      social
      spicetify
      utilities
      ;
  };

  services.udiskie = {
    enable = true;
    settings = {
      # workaround for
      # https://github.com/nix-community/home-manager/issues/632
      program_options = {
        # replace with your favorite file manager
        file_manager = "${pkgs.thunar}/bin/thunar";
      };
    };
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

  wayland.windowManager.sway.systemd.variables = ["--all"];
  
  home.backupFileExtension = "bak";

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.11"; # Did you read the comment?
  };
}
