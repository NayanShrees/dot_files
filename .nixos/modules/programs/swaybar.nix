{
  config,
  lib,
  pkgs,
  ...
}:
let
  bg0_h = "#1d2021";
  bg0 = "#282828";
  bg1 = "#3c3836";
  bg2 = "#504945";
  fg0 = "#fbf1c7";
  red = "#cc241d";
  yellow = "#d79921";
  warning = "#fe8019";
  critical = "#fb4934";
  charging = "#b8bb26";

  background =
    color:
    lib.genAttrs [
      "idle_bg"
      "info_bg"
      "good_bg"
      "warning_bg"
      "critical_bg"
    ] (_: color);

  battery = " $icon $percentage.eng(w:1) ";
  batteryIcons = [
    ""
    ""
    ""
    ""
    ""
  ];

  window = pkgs.writeShellScript "sway-window" ''
    focused() {
      swaymsg -t get_tree | ${lib.getExe pkgs.jq} -r '.. | select(.focused?) | .app_id // "" | {firefox: " Firefox", Alacritty: " Terminal"}[.] // .'
    }
    focused
    swaymsg -t subscribe -m '["window", "workspace"]' | while read -r _; do focused || exit; done
  '';
in
{
  wayland.windowManager.sway.config.bars = [
    {
      command = "swaybar";
      statusCommand = "${lib.getExe config.programs.i3status-rust.package} config-default";
      position = "top";
      trayOutput = "none";
      fonts = {
        names = [ "Comic Code Ligatures" ];
        style = "Bold";
        size = 9.0;
      };
      colors = {
        background = bg0_h;
        statusline = fg0;
        focusedWorkspace = {
          border = yellow;
          background = yellow;
          text = bg0_h;
        };
        activeWorkspace = {
          border = bg0;
          background = bg0;
          text = fg0;
        };
        inactiveWorkspace = {
          border = bg0;
          background = bg0;
          text = fg0;
        };
        urgentWorkspace = {
          border = red;
          background = red;
          text = fg0;
        };
      };
      extraConfig = ''
        height 30
        status_padding 0
        status_edge_padding 0
      '';
    }
  ];

  programs.i3status-rust = {
    enable = true;
    bars.default = {
      settings.theme = {
        theme = "native";
        overrides.separator = "";
      };
      blocks = [
        {
          block = "custom";
          command = "${window}";
          persistent = true;
          hide_when_empty = true;
        }
        {
          block = "sound";
          driver = "pipewire";
          format = " $icon {$volume.eng(w:1)|Muted} ";
          max_vol = 100;
          step_width = 1;
          click = [
            {
              button = "left";
              action = "toggle_mute";
            }
          ];
          icons_overrides = {
            volume = [
              ""
              ""
              ""
            ];
            volume_muted = "";
          };
          theme_overrides = background bg0;
        }
        {
          block = "cpu";
          format = "  $utilization.eng(w:1) ";
          theme_overrides = background bg2;
        }
        {
          block = "memory";
          format = "  $mem_used_percents.eng(w:1) ";
          warning_mem = 70;
          critical_mem = 90;
          theme_overrides = background bg1 // {
            warning_fg = warning;
            critical_fg = critical;
          };
        }
        {
          block = "net";
          format = " $icon {$ssid|$device} ";
          inactive_format = " 󰖪 ";
          missing_format = " 󰖪 ";
          icons_overrides.net_wireless = [
            "󰤯"
            "󰤟"
            "󰤢"
            "󰤥"
            "󰤨"
          ];
        }
        {
          block = "battery";
          format = battery;
          full_format = battery;
          not_charging_format = battery;
          empty_format = battery;
          good = 100;
          warning = 20;
          critical = 10;
          icons_overrides = {
            bat = batteryIcons;
            bat_charging = batteryIcons;
          };
          theme_overrides = background bg2 // {
            good_fg = charging;
            warning_fg = warning;
            critical_fg = critical;
          };
        }
        {
          block = "time";
          interval = 1;
          format = " $timestamp.datetime(f:'%H:%M:%S %A %d-%B-%Y') ";
        }
      ];
    };
  };
}
