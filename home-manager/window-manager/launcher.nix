{ ... }:
{
  programs.vicinae = {
    enable = true;
    enableLibrewolfIntegration = true;

    systemd = {
      enable = true;
      autoStart = true;  # Default is true
    };

    settings = {
      # Optional: customize theme, font, etc.
      theme.dark.name = "vicinae-dark";
      launcher_window.opacity = 0.98;
    };
  };

  # home.file.".config/niri" = {
  #   source = ./xdg-config/niri/;
  #   recursive = true;
  # };
}
