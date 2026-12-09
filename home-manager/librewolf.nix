{ pkgs, ... }:
{
  programs.librewolf = {
    enable = true;
    settings = {
      # Enable WebGL, cookies and history
      "webgl.disabled" = false;
      "privacy.resistFingerprinting" = false;
      "privacy.clearOnShutdown.history" = false;
      "privacy.clearOnShutdown.cookies" = false;
      "network.cookie.lifetimePolicy" = 0;

      # Vertical sidebar
      "sidebar.revamp" = true;
      "sidebar.verticalTabs" = true;

      # Use dark browser theme
      "browser.theme.content-theme" = 0;
      "browser.theme.toolbar-theme" = 0;

      # Force dark mode for websites
      "layout.css.prefers-color-scheme.content-override" = 0;

      # Use dark mode for Firefox UI
      "ui.systemUsesDarkTheme" = 1;
    };

    # Addons/Themes I couldnt bother to write a nix package for to install 
    # https://addons.mozilla.org/en-US/firefox/addon/amoled-black/
    # https://addons.mozilla.org/en-US/firefox/addon/youtube-recommended-videos/
    # https://addons.mozilla.org/en-US/firefox/addon/disable-ai/

    # One day stylus, CSS, remove rounded, all needs to be square :)
    
    globalExtensions = with pkgs.nur.repos.rycee.firefox-addons; [
      vimium-c
      sponsorblock
      {
        package = ublock-origin;
        settings = {
          private_browsing = true;
        };
      }
      {
        package = darkreader;
        settings = {
          enabled = true;
          detectDarkTheme = true;
          theme = {
            mode = 1;
            brightness = 100;
            contrast = 20;
            sepia = 100;
            grayscale = 90;
          };
        };
      }
    ];

  };
}
