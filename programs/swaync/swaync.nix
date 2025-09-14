{ ... }:

{
  services.swaync = {
    enable = true;
    style = ./style.css;
    settings = {
      positionX = "right";
      positionY = "top";
      layer = "overlay";
      control-center-layer = "top";
      layer-shell = true;
      cssPriority = "application";
      control-center-margin-top = 0;
      control-center-margin-bottom = 0;
      control-center-margin-right = 0;
      control-center-margin-left = 0;
      notification-2fa-action = true;
      notification-inline-replies = true;
      notification-icon-size = 64;
      notification-body-image-height = 100;
      notification-body-image-width = 200;
      timeout = 10;
      timeout-low = 5;
      timeout-critical = 0;
      fit-to-screen = true;
      control-center-width = 500;
      notification-window-width = 500;
      keyboard-shortcuts = true;
      image-visibility = "when-available";
      transition-time = 200;
      hide-on-clear = false;
      hide-on-action = true;
      script-fail-notify = true;
      widgets = [
        "buttons-grid"
        "dnd"
        "title"
        "notifications"
        "mpris"
        "volume"
      ];
      widget-config = {
        title = {
          text = "Notifications";
          clear-all-button = true;
          button-text = "Clear All";
        };
        dnd = {
          text = "Do Not Disturb";
          button-text = "Toggle DND";
        };
        label = {
          max-lines = 5;
          text = "Label Text";
        };
        mpris = {
          image-size = 96;
          image-radius = 12;
          loop-carousel = true;
          autohide = true;
        };
        volume = {
          label = "󰕾";
        };
        buttons-grid = {
          buttons-per-row = 4;
          actions = [
            {
              label = "󰕾";
              command = "ghostty --title='wiremix' -e wiremix";
              type = "normal";
            }
            {
              label = "󰤨";
              command = "iwmenu -l fuzzel";
              type = "normal";
            }
            {
              label = "󰂯";
              command = "bzmenu -l fuzzel";
              type = "normal";
            }
            {
              label = "󰐥";
              command = "wlogout";
              type = "normal";
            }
          ];
        };
      };
    };
  };
}
