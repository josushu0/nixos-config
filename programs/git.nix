{ ... }:

{
  programs.git = {
    enable = true;
    userName = "Josué Israel";
    userEmail = "josue.martell@proton.me";
    extraConfig = {
      init.defaultBranch = "main";
    };
  };
}
