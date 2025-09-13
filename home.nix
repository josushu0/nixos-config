{ ... }:

{
  imports = [
    ./programs/index.nix
  ];

  home.username = "josue";
  home.homeDirectory = "/home/josue";

  home.file.".config/niri/config.kdl".source = ./programs/niri/niri.kdl;

  home.stateVersion = "25.05";

  programs.home-manager.enable = true;
}
