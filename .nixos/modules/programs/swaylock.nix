{ ... }:
let
  black = "000000";
  white = "ffffff";
  yellow = "aa5500";
  green = "00aa00";
  red = "ff5555";
in
{
  programs.swaylock = {
    enable = true;
    settings = {
      color = black;
      font = "Monospace";
      ignore-empty-password = true;
      indicator-idle-visible = true;
      indicator-radius = 100;
      indicator-thickness = 5;

      inside-color = black;
      inside-clear-color = black;
      inside-caps-lock-color = black;
      inside-ver-color = black;
      inside-wrong-color = black;

      ring-color = yellow;
      ring-clear-color = yellow;
      ring-caps-lock-color = yellow;
      ring-ver-color = green;
      ring-wrong-color = red;

      key-hl-color = white;
      caps-lock-key-hl-color = white;
      bs-hl-color = red;
      caps-lock-bs-hl-color = red;

      text-color = white;
      text-clear-color = white;
      text-caps-lock-color = white;
      text-ver-color = green;
      text-wrong-color = red;
    };
  };
}
