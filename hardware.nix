{ ... }:
let
  nixos-hardware = builtins.fetchTarball https://github.com/NixOS/nixos-hardware/archive/master.tar.gz;
  npins-source = import ./npins/default.nix;
  cachy-source = import npins-source.nix-cachyos-kernel;
  cachy-kernel =
    cachy-source.outputs.legacyPackages.x86_64-linux.linuxPackages-cachyos-lts-x86_64-v3; # stability
    # cachy-source.outputs.legacyPackages.x86_64-linux.linuxPackages-cachyos-eac; # easy anti cheat comapatibility
    # cachy-source.outputs.legacyPackages.x86_64-linux.linuxPackages-cachyos-lts-v3; # specific for ur cpu architecture
    # cachy-source.outputs.legacyPackages.x86_64-linux.linuxPackages-cachyos-latest; # latest feature
in
{
  imports = [
    # Include the results of the hardware scan.
    "${nixos-hardware}/lenovo/ideapad/15alc6"
    ./hardware-configuration.nix
  ];

  boot.kernelPackages = cachy-kernel; # this shit compiles, to change kernel variant, see input above

  hardware.cpu.amd.updateMicrocode = true;

  hardware.graphics = { # trying to see if this works ffmpeg-vaapi (if filmcraft detects it) HEVC/H.265
    enable = true;
    enable32Bit = true;
  };

  hardware.enableAllFirmware = true; # camera

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
    settings = {
      General = {
        # Shows battery charge of connected devices on supported
        # Bluetooth adapters. Defaults to 'false'.
        Experimental = true;
        # When enabled other devices can connect faster to us, however
        # the tradeoff is increased power consumption. Defaults to
        # 'false'.
        FastConnectable = false;
      };
      Policy = {
        # Enable all controllers when they are found. This includes
        # adapters present on start as well as adapters that are plugged
        # in later on. Defaults to 'true'.
        AutoEnable = false;
      };
    };
  };
}
