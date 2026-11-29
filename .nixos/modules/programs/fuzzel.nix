{ ... }:

{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "Comic Code Ligatures:size=12";
        terminal = "alacritty -e";
        layer = "overlay";
        icon-theme = "Numix-Circle";
      };
      colors = {
        background = "282828f2";
        text = "ebdbb2ff";
        message = "ebdbb2ff";
        prompt = "a89984ff";
        placehokder = "928374ff";
        input = "fbf1c7ff";
        match = "fadb2fff";
        selection = "504945ff";
        selection-text = "fbf1c7ff";
        selection-match = "fe8019ff";
        counter = "928374ff";
        border = "d79921ff";
      };
      border = {
        width = 2;
        radius = 5;
      };
    };
  };
}
