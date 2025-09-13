{ ... }:

{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        use-bold = true;
        prompt = "❯";
        icon-theme = "MoreWaita";
        vertical-pad = 12;
        inner-pad = 8;
      };

      colors = {
        background = "191724ff";
        text = "e0def4ff";
        prompt = "31748fff";
        placeholder = "908caaff";
        input = "e0def4ff";
        match = "31748fff";
        selection = "ebbcbaff";
        selection-text = "191724ff";
        selection-match = "eb6f92ff";
        counter = "31748fff";
        border = "31748fff";
      };

      border = {
        width = 4;
        radius = 12;
      };
    };
  };
}
