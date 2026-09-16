# Shared NixOS configuration for every host in ./hosts.
# Host-specific hardware, disk layout, hostname, and stateVersion live in
# ./hosts/<hostname>/default.nix.
{ inputs, ... }:
{
  imports = [
    (inputs.import-tree ./system)
    ./home-manager
  ];
}
