{ pkgs, ... }:
{
  # Enable CUPS to print documents.
  services.printing.enable = true;
  services.flatpak.enable = true; # sober(roblox)
}
