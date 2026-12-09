{ pkgs, ... }:
{
  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  services.libinput = {
    enable = true;
    # Touchpad
    touchpad = {
      naturalScrolling = true; # Enables Natural scrolling
      accelProfile = "flat";   # Disables mouse acceleration
    };

    # Mouse
    mouse = {
      naturalScrolling = true; # Enables Natural scrolling
      accelProfile = "flat";   # Disables mouse acceleration
    };
  };
}
