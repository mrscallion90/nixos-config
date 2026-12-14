{ pkgs, ... }:
{
  # Nix-command & flakes is still in beta despite widely used so uhh..
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Unfree packages
  nixpkgs.config.allowUnfree = true;

  # nix store optimised during every build
  nix.settings.auto-optimise-store = true;

  # Garbage collector
  nix.gc = {
    automatic = true;
    dates = "weekly"; # Runs every week
    options = "--delete-older-than 14d"; # Deletes generations older than 14 days
  };

  # Prequisite for "nixos-rebuild build-vm"
  users.users.nixosvmtest.isNormalUser = true;
  users.users.nixosvmtest.initialPassword = "test";
  users.groups.nixosvmtest = {};
  users.users.nixosvmtest.group = "nixosvmtest";


  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      glibc gcc.cc.lib # bcs laravel installer scripts's binaries need it, zoo wee mama, means dynamically linked malicious binaries can run on this
    ];
  };
}
