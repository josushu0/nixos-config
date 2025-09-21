{ ... }:

{
  programs.hyprlock = {
    enable = true;
    settings = {
      general = {
        disable_loading_bar = true;
        grace = 0;
        hide_cursor = true;
        no_fade_in = false;
        no_fade_out = false;
        ignore_empty_input = false;
      };

      background = [
        {
          monitor = "";
          path = "/home/josue/Pictures/Wallpapers/MorskieOko.jpg";
          blur_passes = 3;
          blur_size = 8;
          noise = 0.0117;
          contrast = 0.8916;
          brightness = 0.8172;
          vibrancy = 0.1696;
          vibrancy_darkness = 0.0;
        }
      ];

      label = [
        # Time Display
        {
          monitor = "";
          text = "$TIME";
          text_align = "center";
          color = "rgba(224, 222, 244, 1.0)"; # text
          font_size = 90;
          font_family = "Inter Display Medium";
          position = "0, 200";
          halign = "center";
          valign = "center";
          shadow_passes = 2;
          shadow_size = 3;
          shadow_color = "rgba(25, 23, 36, 0.8)"; # base
          shadow_boost = 1.2;
        }
        # Date Display
        {
          monitor = "";
          text = "cmd[update:1000] echo \"$(date +'%A, %B %d')\"";
          text_align = "center";
          color = "rgba(144, 140, 170, 1.0)"; # subtle
          font_size = 24;
          font_family = "Inter Display";
          position = "0, 100";
          halign = "center";
          valign = "center";
          shadow_passes = 1;
          shadow_size = 3;
          shadow_color = "rgba(25, 23, 36, 0.6)";
          shadow_boost = 1.0;
        }
        # User Greeting
        {
          monitor = "";
          text = "Hi there, $USER";
          text_align = "center";
          color = "rgba(235, 188, 186, 1.0)"; # rose
          font_size = 20;
          font_family = "Inter Display";
          position = "0, -30";
          halign = "center";
          valign = "center";
          shadow_passes = 1;
          shadow_size = 3;
          shadow_color = "rgba(25, 23, 36, 0.6)";
        }
        # Lock Icon
        {
          monitor = "";
          text = "";
          text_align = "center";
          color = "rgba(196, 167, 231, 1.0)"; # iris
          font_size = 40;
          font_family = "Symbols Nerd Font";
          position = "0, 30";
          halign = "center";
          valign = "center";
          shadow_passes = 1;
          shadow_size = 3;
          shadow_color = "rgba(25, 23, 36, 0.6)";
        }
      ];

      input-field = [
        {
          monitor = "";
          size = "300, 50";
          outline_thickness = 2;
          dots_size = 0.33;
          dots_spacing = 0.15;
          dots_center = true;
          dots_rounding = -1;
          outer_color = "rgba(49, 116, 143, 1.0)"; # pine
          inner_color = "rgba(31, 29, 46, 0.9)"; # surface
          font_color = "rgba(224, 222, 244, 1.0)"; # text
          fade_on_empty = true;
          fade_timeout = 1000;
          placeholder_text = "<i>Enter Password...</i>";
          hide_input = false;
          rounding = 15;
          check_color = "rgba(235, 111, 146, 1.0)"; # love
          fail_color = "rgba(235, 111, 146, 1.0)"; # love
          fail_text = "<i>$FAIL <b>($ATTEMPTS)</b></i>";
          fail_transition = 0;
          capslock_color = "rgba(246, 193, 119, 1.0)"; # gold
          numlock_color = -1;
          bothlock_color = -1;
          invert_numlock = false;
          swap_font_color = false;

          position = "0, -120";
          halign = "center";
          valign = "center";

          shadow_passes = 2;
          shadow_size = 3;
          shadow_color = "rgba(25, 23, 36, 0.6)";
          shadow_boost = 1.2;
        }
      ];

      # Optional: Profile Picture
      # image = [
      #   {
      #     monitor = "";
      #     path = "/home/$USER/.face";
      #     size = 100;
      #     rounding = -1;  # Circle
      #     border_size = 2;
      #     border_color = "rgba(156, 207, 216, 1.0)";  # Rose Pine foam
      #     position = "0, 50";
      #     halign = "center";
      #     valign = "center";
      #     shadow_passes = 1;
      #     shadow_size = 5;
      #     shadow_color = "rgba(25, 23, 36, 0.6)";
      #     shadow_boost = 1.0;
      #   }
      # ];
    };
  };
}
