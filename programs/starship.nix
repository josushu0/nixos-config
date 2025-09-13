{ lib, config, ... }:

{
  programs.starship = {
    enable = true;
    enableNushellIntegration = true;
    configPath = "${config.xdg.configHome}/starship/starship.toml";
    settings = {
      format = lib.concatStrings [
        "$username"
        "$hostname"
        "$directory"
        "$git_branch"
        "$git_commit"
        "$git_state"
        "$git_status"
        "$character"
      ];
      git_branch = {
        format = "[$branch(:$remote_branch)]($style) ";
      };
      git_status = {
        format = "([$all_status$ahead_behind]($style) )";
      };
    };
  };
}
