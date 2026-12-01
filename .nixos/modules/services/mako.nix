{ ... }:
let
  bg0_h = "#1d2021";
  bg2 = "#504945";
  fg0 = "#fbf1c7";
  fg4 = "#a89984";
  red = "#cc241d";
  faded_blue = "#076678";
in
{
  services.mako = {
    enable = true;
    settings = {
      font = "Comic Code Ligatures 12";
      background-color = bg0_h;
      text-color = fg0;
      border-color = faded_blue;
      border-size = 2;
      border-radius = 0;
      progress-color = "over ${faded_blue}";
      padding = "10";
      margin = "10";
      width = 350;
      max-icon-size = 48;
      default-timeout = 5000;

      "urgency=low" = {
        border-color = bg2;
        text-color = fg4;
      };

      "urgency=critical" = {
        border-color = red;
        default-timeout = 0;
      };

      "mode=do-not-disturb".invisible = 1;
    };
  };
}
