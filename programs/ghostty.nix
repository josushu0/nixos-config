{ ... }:

{
  programs.ghostty = {
    enable = true;
    settings = {
      font-family = "Monaspace Argon";
      theme = "dark:rose-pine,light:rose-pine-dawn";
      window-decoration = "none";
      window-padding-balance = true;
      window-padding-x = 5;
      window-padding-y = 4;
      command = "nu";
      confirm-close-surface = false;
    };
  };
}
