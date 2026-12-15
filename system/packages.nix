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
    # Required by services
    # Service: Configure Microphone
    alsa-utils pulseaudio

    xwayland-satellite # to run xwayland like steam on niri
  ];
}
