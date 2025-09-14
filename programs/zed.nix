{ ... }:

{
  programs.zed-editor = {
    enable = true;
    extensions = [
      "rose-pine-theme"
      "nix"
      "nu"
      "css"
      "html"
      "vue"
      "toml"
      "php"
      "emmet"
      "kdl"
    ];
    userSettings = {
      vim_mode = true;
      theme = "Rosé Pine";
      buffer_font_family = "Monaspace Neon";
      buffer_line_height = {
        "custom" = 1.618;
      };
      buffer_font_size = 16;
      base_keymap = "VSCode";
      collaboration_panel = {
        button = false;
        dock = "right";
      };
      outline_panel = {
        button = false;
        dock = "right";
      };
      git_panel = {
        button = false;
        dock = "right";
      };
      project_panel = {
        button = false;
        dock = "right";
      };
      debugger = {
        button = false;
        dock = "right";
      };
      agent = {
        button = false;
        dock = "right";
      };
      notification_panel = {
        button = false;
        dock = "right";
      };
      terminal = {
        button = false;
      };
      tabs = {
        close_position = "left";
      };
    };
  };
}
