
{ ... }:
{
  programs.waybar = {
    enable = true;
    settings.main = {
      modules-left = [ "niri/workspaces" ];
      modules-center = [ "clock" ];
      modules-right = [
        "tray"
        "network"
        "bluetooth"
        "pipewire"
        "battery"
        "custom/notification"
      ];

      "niri/workspaces" = {
        format = "{icon}";
      };

      clock = {
        format = "{:%H:%M}";
        tooltip-format = "<tt>{calendar}</tt>";
      };

      battery = {
        format = "{capacity}% {icon}";
        format-icons = [ "" "" "" "" "" "" "" "" "" "" ];
      };

      network = {
        format-wifi = " {essid}";
        format-ethernet = "";
        format-disconnected = "";
        tooltip-format-wifi = "{essid} ({signalStrength}%)";
      };

      bluetooth = {
        format = "";
        format-off = "";
        format-connected = "";
      };

      tray = {
        spacing = 8;
      };

      pulseaudio = {
        format = "{icon}";
        format-muted = "";
        format-icons = {
          default = [ "" "" "" ];
        };
      };

      pipewire = {
        format = "{icon}";
        format-muted = "";
        format-icons = {
          default = [ "" "" "" ];
        };
      };


      "custom/notification" = {
        "tooltip" = false;
        "format" = "{icon}";
        "format-icons" = {
          "notification" = "";
          "dnd-notification" = "";
          "inhibited-notification" = "";
          "inhibited-none" = "";
          "dnd-inhibited-notification" = "";
          "dnd-inhibited-none" = "";
        };
        "return-type" = "json";
        "exec-if" = "which swaync-client";
        "exec" = "swaync-client -swb";
        "on-click" = "swaync-client -t -sw";
        "on-click-right" = "swaync-client -d -sw";
        "escape" = true;
      };
    };
  };

  home.file.".config/waybar/style.css".source = ./xdg-config/waybar/style.css;
}
