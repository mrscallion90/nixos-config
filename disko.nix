# Reusable single-disk GPT layout for disko.
#
# A host opts in and sets its own disk identifiers, for example:
#   (import ../../disko.nix { device = "/dev/nvme0n1"; ... })
#
# The EFI partition is mounted at /boot and the remaining space is a single
# ext4 root filesystem. PARTUUIDs are passed through so existing filesystems
# keep their stable /dev/disk/by-partuuid mount paths.
{
  device ? "/dev/nvme0n1",
  diskName ? "main",
  efiSize ? "1G",
  efiType ? "EF00",
  efiUuid ? "228390b9-9d3e-4bb6-a96f-302cde20ee60",
  efiLabel ? "EFI",
  rootSize ? "100%",
  rootUuid ? "4717b8bd-a2b2-4454-a64d-7176bc9644d3",
  rootLabel ? "root",
}:
{ ... }:
{
  disko.devices.disk.${diskName} = {
    type = "disk";
    inherit device;
    content = {
      type = "gpt";
      partitions = {
        EFI = {
          size = efiSize;
          type = efiType;
          uuid = efiUuid;
          label = efiLabel;
          content = {
            type = "filesystem";
            format = "vfat";
            mountpoint = "/boot";
            mountOptions = [ "fmask=0077" "dmask=0077" ];
          };
        };
        root = {
          size = rootSize;
          uuid = rootUuid;
          label = rootLabel;
          content = {
            type = "filesystem";
            format = "ext4";
            mountpoint = "/";
          };
        };
      };
    };
  };
}
