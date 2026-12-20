{ config, inputs, lib, pkgs, ... }:
let
  # Auto-import every Home Manager module in this directory, except this
  # NixOS-level wiring module itself.
  hmModules = inputs.import-tree.filterNot (path: path == "/default.nix") ./.; # avoid infinite self-recursion
in
{
  nixpkgs.config.allowUnfree = true;

  # Expose unstable packages and NUR on pkgs
  nixpkgs.overlays = [
    (final: prev: {
      unstable = import inputs.nixpkgs-unstable {
        system = final.stdenv.hostPlatform.system;
        config = config.nixpkgs.config;
      };

      # librewolf.nix where it's used
      nur = inputs.nur.legacyPackages.${final.stdenv.hostPlatform.system};
    })
  ];

  # User setup
  users.users.user = {
    isNormalUser = true;
    description = "user";
    extraGroups = [
      "networkmanager" "video" "input"
      "wheel"
      "docker" "vboxusers"
    ];
    shell = pkgs.fish;
  };

  # For the fish shell :)
  programs.fish.enable = true;

  # Also use system packages settings as well
  home-manager.useGlobalPkgs = true;

  # Back up conflicting pre-existing files (e.g. ~/.config/helix/config.toml)
  # instead of failing activation.
  home-manager.backupFileExtension = "hm-backup";

  # Home manager
  home-manager.users.user = {
    imports = [
      "${inputs.plasma-manager}/modules"
      inputs.dsh-nix.homeManagerModules.dsh
      hmModules
    ];

    home = {
      # Environment variables
      sessionVariables = {
        EDITOR = "nvim";
      };
    };

    # The state version is required and should stay at the version you
    # originally installed.
    home.stateVersion = "26.11"; # DONT CHANGE
  };
}
