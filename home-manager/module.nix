{ config, pkgs, ... }:
let
  home-manager    = builtins.fetchTarball https://github.com/nix-community/home-manager/archive/release-26.11.tar.gz;
  unstableTarball = builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz;
  NUR = builtins.fetchTarball https://github.com/nix-community/NUR/archive/main.tar.gz;
  plasma-manager = builtins.fetchTarball https://github.com/nix-community/plasma-manager/archive/trunk.tar.gz;
in
{
  imports =
    [
      "${home-manager}/nixos"
    ];

  nixpkgs.config = {
    # Allow unfree packages
    allowUnfree = true;

    # Allow unstable packages
    packageOverrides = pkgs: {
      unstable = import unstableTarball {
        config = config.nixpkgs.config;
      };

      # librewolf.nix where it's used
      nur = import NUR {
        inherit pkgs;
      };
    };
  };

  # User setup
  users.users.user = {
    isNormalUser = true;
    description = "user";
    initialPassword = "1234"; # build-vm purposes
    extraGroups = [ 
      "networkmanager" "video" "input" 
      "wheel" 
      "docker" "vboxusers"
      ];
    shell = pkgs.fish;
  };


  # For the fish shell :)
  programs.fish.enable = true;

  # Also use system packages seetings as well
  home-manager.useGlobalPkgs = true;

  # Home manager
  home-manager.users.user = {

    imports = [
      "${plasma-manager}/modules"

      ./packages.nix
      ./opencode.nix
      ./music-player-daemon.nix
      ./fish.nix
      ./git.nix
      ./librewolf.nix
      ./kitty.nix

      ./plasma/module.nix
      ./neovim/module.nix
      ./window-manager/module.nix
    ];

    home = {
      # Enviroment variables
      sessionVariables = {
        # EDITOR = "hx";
        EDITOR = "nvim";
      };
    };

    # The state version is required and should stay at the version you
    # originally installed.
    home.stateVersion = "26.11"; # DONT CHANGE
  };
}
