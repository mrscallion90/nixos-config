{ ... }:
{
  programs.kitty = {
    enable = true;

    # themeFile = "ENCOM";
    # themeFile = "Flatland";
    # themeFile = "Floraverse";
    # themeFile = "Glacier";
    # themeFile = "LiquidCarbonTransparent"; # Pure black, hell yea
    # themeFile = "Monalisa";
    # themeFile = "Borland"; # Temple OS-ish
    # themeFile = "Cobalt_Neon"; # Green
    # themeFile = "Cyberpunk-Neon"; # Ghostty-ish
    # themeFile = "Dark_Pastel"; # Contrast, black and white :)
    # themeFile = "Constant_Perceptual_Luminosity_dark";
    # themeFile = "Aquarium_Light"; # Light theme
    themeFile = "Nord";

    settings = {
      font_family = "Iosevka Nerd Font Mono";
      # font_family = "DepartureMono Nerd Font Mono";
      font_size = 12;

      dynamic_background_opacity = true;
      background_opacity = "0.85";
      background_blur = "20";

      confirm_os_window_close = 0;
      enable_audio_bell = false;

      cursor_shape = "block";
      cursor_trail = 10;
      start_threshold = 0;
      window_padding_width = 8;

      scrollback_lines = 10000;
    };
  };
}
