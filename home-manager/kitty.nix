{ ... }:
{
  programs.kitty = {
    enable = true;

    # themeFile = "ENCOM";
    # themeFile = "Flatland";
    # themeFile = "Floraverse";
    # themeFile = "Glacier";
    themeFile = "LiquidCarbonTransparentInverse";
    # themeFile = "Monalisa";

    settings = {
      # font_family = "Iosevka Nerd Font Mono";
      font_family = "DepartureMono Nerd Font Mono";
      font_size = 12;

      dynamic_background_opacity = true;
      background_opacity = "0.95";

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
