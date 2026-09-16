{ pkgs, ... }:
{
  # Nix-command & flakes is still in beta despite widely used so uhh..
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Unfree packages
  nixpkgs.config.allowUnfree = true;

  # CachyOS kernel binary cache
  # https://github.com/xddxdd/nix-cachyos-kernel/blob/master/docs/binary-cache.md
  nix.settings.substituters = [ "https://cache.lantian.pub/lantian" ];
  nix.settings.trusted-public-keys = [
    "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
  ];

  # nix store optimised during every build
  nix.settings.auto-optimise-store = true;

  # Garbage collector
  nix.gc = {
    automatic = true;
    dates = "weekly"; # Runs every week
    options = "--delete-older-than 14d"; # Deletes generations older than 14 days
  };

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      glibc gcc.cc.lib # bcs laravel installer scripts's binaries need it, zoo wee mama, means dynamically linked malicious binaries can run on this
    ];
  };
}
