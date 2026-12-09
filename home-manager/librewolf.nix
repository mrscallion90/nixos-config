{ ... }:
{
  programs.librewolf = {
    enable = true;
    # Enable WebGL, cookies and history
    settings = {
      "webgl.disabled" = false;
      "privacy.resistFingerprinting" = false;
      "privacy.clearOnShutdown.history" = false;
      "privacy.clearOnShutdown.cookies" = false;
      "network.cookie.lifetimePolicy" = 0;
    };

    globalExtensions = with pkgs.nur.repos.rycee.firefox-addons; [
    vimium-c
    dark-reader
    {
      package = ublock-origin;
      settings = {
        private_browsing = true;
      };
    }
  ]
  };
}
