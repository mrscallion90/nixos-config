{ pkgs, ... }:
{
  # Root packages
  environment.systemPackages = with pkgs; [
    # Virtual Mic with Noise Supression Audio
    rnnoise-plugin # Used in modules/audio.nix
    # Internet download
    wget links2 toybox
    # Debugging
    helix
    # Audio tools (alsa-utils is used by the udev microphone-boost rule)
    alsa-utils pulseaudio

    efibootmgr

    xwayland-satellite # to run xwayland like steam on niri
  ];
}
