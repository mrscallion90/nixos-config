{ config, ... }:
{
  home.file.".config/niri" = {
    source = ./xdg-config/niri;
    recursive = true;
  };

  # check system/services.nix and system/packages.nix
}
