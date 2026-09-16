{ pkgs, ... }:
{
  programs.swaylock = {
    enable = true;
    package = pkgs.swaylock-effects;
    settings = {
      screenshot = true;
      effect-blur = "9x9";
      clock = true;
      show-failed-attempts = true;
    };
  };

  # home.file.".config/niri" = {
  #   source = ./xdg-config/niri/;
  #   recursive = true;
  # };
}
