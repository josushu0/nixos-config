{ ... }:

{
  programs.ghostty = {
    enable = true;
    settings = {
      font-family = "Monaspace Argon";
      theme = "dark:Rose Pine,light:Rose Pine Dawn";
      window-decoration = "none";
      window-padding-balance = true;
      window-padding-x = 5;
      window-padding-y = 4;
      command = "nu";
      confirm-close-surface = false;
    };
  };
}
