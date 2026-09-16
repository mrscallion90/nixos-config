{ ... }:
{
  services.swaync = {
    enable = true;
    settings = {
      positionX = "right";
      positionY = "top";
      layer = "top";
      control-center-layer = "top";
      layer-shell = true;
      cssPriority = "user";
      timeout = 10;
      hide-on-clear = true;
      widgets = [
        "inhibitors"
        "notifications"
        "dnd"
        "mpris"
      ];
    };
  };
}
