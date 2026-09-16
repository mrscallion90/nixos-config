{ config, ... }:
{
  services.printing.enable = true;
  services.flatpak.enable = true;

  services.displayManager = {
    sddm = {
      enable = true;
      wayland.enable = true;
    };
    defaultSession = "niri";
  };

}
