{ ... }:
{
  imports = [
    ./boot.nix
    ./networking.nix
    ./locale.nix
    ./security.nix
    ./nix.nix
    ./packages.nix
    ./programs.nix
    ./desktop.nix
    ./virtualisation.nix
    ./audio.nix
    ./services.nix
    ./fonts.nix
  ];
}
