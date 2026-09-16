{ pkgs, ... }:
{
  # Sibling modules are auto-imported by import-tree in ../../default.nix.
  home.packages = with pkgs; [
    swaybg # wallpaper
  ];
}
