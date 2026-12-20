# Host: the-greatest-larp-machine-known-to-man
{ ... }:
{
  imports = [
    ./hardware.nix
    (import ../../disko.nix {
      device = "/dev/nvme0n1";
      efiUuid = "228390b9-9d3e-4bb6-a96f-302cde20ee60";
      rootUuid = "4717b8bd-a2b2-4454-a64d-7176bc9644d3";
    })
  ];

  # This value defines the first version of NixOS installed on this host.
  # Do not change it after the initial install.
  system.stateVersion = "26.11";
}
