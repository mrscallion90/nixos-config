{ pkgs, ... }:
{
  imports = [
    ./window-manager.nix
    ./launcher.nix
    ./status-bar.nix

    ./lockscreen.nix
    ./notification.nix
    # ./night-light.nix
  ];

  home.packages = with pkgs; [
    swaybg # wallpaper
  ];
}
