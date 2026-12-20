{ ... }:
{
  virtualisation.virtualbox.host = {
    enable = true;
    enableKvm = true;
    addNetworkInterface = false;  # Must be false when enableKvm = true
  };

  # Docker for xampp
  virtualisation.docker.enable = true;
}
