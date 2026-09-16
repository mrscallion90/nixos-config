{
  description = "Portable multi-host NixOS configurations";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Keep this input's own nixpkgs pin so the kernel derivation matches the
    # upstream Hydra binary cache (cache.lantian.pub/lantian).
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager/trunk";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    import-tree.url = "github:denful/import-tree";

    dsh-nix = {
      url = "github:Samuka007/dsh-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ nixpkgs, home-manager, ... }:
    let
      inherit (nixpkgs) lib;

      # Each directory under ./hosts is a host whose flake attribute is its
      # directory name. A host directory owns its hardware and disk layout.
      hostFiles = ((inputs.import-tree.filter (lib.hasSuffix "/default.nix")).leaves) ./hosts;

      mkHost = path:
        let
          name = baseNameOf (dirOf (toString path));
        in
        {
          inherit name;
          value = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            specialArgs = {
              inherit inputs;
              hostName = name;
            };
            modules = [
              ./configuration.nix
              path
              home-manager.nixosModules.home-manager
              inputs.disko.nixosModules.disko
            ];
          };
        };
    in
    {
      nixosConfigurations = lib.listToAttrs (map mkHost hostFiles);
    };
}
