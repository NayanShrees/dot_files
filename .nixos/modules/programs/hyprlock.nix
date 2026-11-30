{ lib, pkgs, ... }:
let
  font = "Monospace";
  black = "rgb(000000)";
  white = "rgb(ffffff)";
  yellow = "rgb(aa5500)";
  green = "rgb(00aa00)";
  red = "rgb(ff5555)";
in
{
  programs.hyprlock = {
    enable = true;
    settings = {
      general = {
        hide_cursor = true;
        ignore_empty_input = true;
      };

      animations = {
        enabled = true;
        bezier = "linear, 1, 1, 0, 0";
        animation = [
          "fadeIn, 1, 5, linear"
          "fadeOut, 1, 5, linear"
          "inputFieldDots, 1, 2, linear"
        ];
      };

      background = [
        {
          monitor = "";
          color = black;
        }
      ];

      input-field = [
        {
          monitor = "";
          size = "20%, 5%";
          outline_thickness = 2;
          rounding = 0;
          inner_color = black;
          outer_color = yellow;
          check_color = green;
          fail_color = red;
          font_color = white;
          font_family = font;
          fade_on_empty = false;
          placeholder_text = "password";
          fail_text = "$PAMFAIL";
          dots_text_format = "*";
          position = "0, -20";
          halign = "center";
          valign = "center";
        }
      ];

      label = [
        {
          monitor = "";
          text = "$TIME";
          color = white;
          font_size = 90;
          font_family = font;
          position = "0, 120";
          halign = "center";
          valign = "center";
        }
        {
          monitor = "";
          text = ''cmd[update:1000] ${lib.getExe' pkgs.coreutils "date"} +"%A %-d %B %Y - %H:%M:%S"'';
          color = white;
          font_size = 14;
          font_family = font;
          position = "-10, -10";
          halign = "right";
          valign = "top";
        }
      ];
    };
  };
}
