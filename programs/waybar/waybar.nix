{ ... }:

{
  programs.waybar = {
    enable = true;
    style = ./style.css;
    settings = [
      {
        layer = "top";
        position = "top";
        modules-left = [
          "niri/workspaces"
          "niri/window"
        ];
        modules-center = [ "clock" ];
        modules-right = [
          "group/status"
        ];

        "niri/workspaces" = {
          format = "{icon}";
          format-icons = {
            active = "";
            default = "";
          };
        };

        clock = {
          format = "{:%a, %d. %b  %H:%M}";
        };

        "group/status" = {
          orientation = "inherit";
          modules = [
            "network"
            "bluetooth"
            "pulseaudio"
            "custom/logout"
          ];
        };

        network = {
          format-wifi = "{icon}";
          format-ethernet = "{icon}";
          format-disconnected = "";
          tooltip-format-wifi = "{essid} ({signalStrength}%)";
          tooltip-format-ethernet = "{ifname}";
          max-length = 50;
          format-icons = {
            ethernet = "󰈀";
            wifi = "󰖩";
          };
          # on-click = "iwmenu -l fuzzel";
          on-click = "swaync-client -t";
        };

        pulseaudio = {
          format = "{icon}";
          format-muted = "󰝟";
          format-icons = {
            default = [
              "󰕿"
              "󰖀"
              "󰕾"
            ];
          };
          scroll-step = 1;
          on-scroll-up = "swayosd-client --output-volume raise";
          on-scroll-down = "swayosd-client --output-volume lower";
          # on-click = "ghostty --title='wiremix' -e wiremix";
          on-click = "swaync-client -t";
          on-click-middle = "swayosd-client --output-volume mute-toggle";
          ignored-sinks = [ "Easy Effects Sink" ];
        };

        bluetooth = {
          format = "";
          format-disabled = "";
          format-connected = "";
          tooltip-format = "{controller_alias}\t{controller_address}";
          tooltip-format-connected = "{controller_alias}\t{controller_address}\n\n{device_enumerate}";
          tooltip-format-enumerate-connected = "{device_alias}\t{device_address}";
          # on-click = "bzmenu -l fuzzel";
          on-click = "swaync-client -t";
        };

        "custom/logout" = {
          format = "󰐥";
          # on-click = "wlogout";
          on-click = "swaync-client -t";
          tooltip = false;
        };
      }
    ];
  };
}
