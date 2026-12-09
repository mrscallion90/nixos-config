
{ pkgs, ... }:

{
  programs.plasma = {
    enable = true;


  kwin.nightLight = {
      enable = true;
      mode = "constant";
      temperature = {
        night = 4400;
      };
  };

    hotkeys.commands."launch-kitty" = {
      name = "Launch Kitty";
      key = "Meta+Return";
      command = "kitty";
    };

    # Appearance
    workspace = {
      lookAndFeel = "org.kde.breezedark.desktop";
      theme = "breeze-dark";
      colorScheme = "BreezeDark";

      # Custom wallpaper
      wallpaper = "/home/user/nixos-config/home-manager/plasma/wallpaper/amoled-katana.png";
    };

    # Top panel
    panels = [
      {
        location = "top";
        height = 40;

        widgets = [
          "org.kde.plasma.kickoff"
          "org.kde.plasma.icontasks"

          "org.kde.plasma.panelspacer"
          "org.kde.plasma.digitalclock"
          "org.kde.plasma.panelspacer"

          {
            systemTray.items = {
              shown = [
                "org.kde.plasma.battery"
                "org.kde.plasma.volume"
                "org.kde.plasma.networkmanagement"
                "org.kde.plasma.bluetooth"
              ];

              hidden = [ ];

              # Battery percentage
              # configs.battery.showPercentage = true;
            };
          }
        ];
      }
    ];


    # Power management
    powerdevil = {
      AC = {
        # Never suspend while charging
        autoSuspend.action = "nothing";
      };

      batteryLevels = {
        # Low battery warning threshold
        lowLevel = 30;

        # Critical battery threshold
        criticalLevel = 5;

        criticalAction = "hibernate";
      };
    };
  };
}

