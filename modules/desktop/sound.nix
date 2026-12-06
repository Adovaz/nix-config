{
  flake.modules.nixos.sound = { ... }: {
    # Enable sound.
    # services.pulseaudio.enable = true;
    # OR
    security.rtkit.enable = true;
    services.avahi.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
      # opens UDP ports 6001-6002
      raopOpenFirewall = true;
      extraConfig.pipewire = {
        "10-airplay" = {
          "context.modules" = [
            {
              name = "libpipewire-module-raop-discover";

              # increase the buffer size if you get dropouts/glitches
              # args = {
              #   "raop.latency.ms" = 500;
              # };
            }
          ];
        };
      };
    };
  };
}
