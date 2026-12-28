{
  config,
  lib,
  pkgs,
  ...
}:
let
  mod = "Mod4";

  bg0_h = "#1d2021";
  bg0 = "#282828";
  bg1 = "#3c3836";
  fg0 = "#fbf1c7";
  fg4 = "#a89984";
  red = "#cc241d";
  faded_blue = "#076678";

  client = background: text: {
    border = background;
    childBorder = background;
    indicator = background;
    inherit background text;
  };

  lock = "exec ${lib.getExe' pkgs.procps "pidof"} hyprlock || ${lib.getExe config.programs.hyprlock.package}";

  lockBeforeSleep = pkgs.writeShellScript "sway-lock-before-sleep" ''
    ${lib.getExe' pkgs.procps "pidof"} hyprlock || {
      ${lib.getExe config.programs.hyprlock.package} --immediate-render &
      ${lib.getExe' pkgs.coreutils "sleep"} 1
    }
  '';

  workspace = pkgs.writeShellScript "sway-workspace" ''
    n=$(swaymsg -t get_workspaces | ${lib.getExe pkgs.jq} '.[] | select(.focused).num')
    case $1 in
      next) n=$((n + 1)) ;;
      prev) n=$((n > 1 ? n - 1 : 1)) ;;
    esac
    if [ "$2" = move ]; then
      swaymsg "move container to workspace number $n; workspace number $n"
    else
      swaymsg "workspace number $n"
    fi
  '';

  screenshot = pkgs.writeShellScript "sway-screenshot" ''
    dir=${config.xdg.userDirs.pictures}/Screenshots
    file=$dir/$(date +%Y-%m-%d_%H-%M-%S).png
    mkdir -p "$dir"
    case $1 in
      area)
        geometry=$(${lib.getExe pkgs.slurp} -b 1d202180 -c 076678ff -w 2) || exit
        ${lib.getExe pkgs.grim} -g "$geometry" "$file"
        ;;
      screen)
        output=$(swaymsg -t get_outputs | ${lib.getExe pkgs.jq} -r '.[] | select(.focused).name')
        ${lib.getExe pkgs.grim} -o "$output" "$file"
        ;;
    esac && ${lib.getExe' pkgs.wl-clipboard "wl-copy"} --type image/png < "$file"
  '';
in
{
  wayland.systemd.target = "sway-session.target";

  wayland.windowManager.sway = {
    enable = true;
    package = null;
    xwayland = false;
    systemd.variables = [ "--all" ];
    config = {
      modifier = mod;
      bars = [ ];
      modes = { };
      gaps.inner = 10;
      window.titlebar = true;
      floating.titlebar = true;
      output = {
        "*".bg = "${../../wallpapers/1661820003935917.jpg} fill";
        "eDP-1".scale = "1.5";
      };

      fonts = {
        names = [ "Comic Code Ligatures" ];
        style = "Bold";
        size = 9.0;
      };

      colors = {
        background = bg0_h;
        focused = client faded_blue fg0;
        focusedInactive = client bg1 fg0;
        unfocused = client bg0 fg4;
        urgent = client red fg0;
        placeholder = client bg0_h fg0;
      };

      input = {
        "type:keyboard" = {
          xkb_numlock = "enabled";
          xkb_layout = "gb";
        };
        "type:pointer" = {
          accel_profile = "flat";
          pointer_accel = "0";
        };
        "type:touchpad" = {
          tap = "enabled";
          natural_scroll = "enabled";
          accel_profile = "flat";
          pointer_accel = "0";
        };
      };

      keybindings = {
        "Ctrl+Alt+t" = "exec alacritty";
        "${mod}+space" = "exec fuzzel";
        "${mod}+q" = "kill";
        "${mod}+Shift+q" = "exit";
        "${mod}+Shift+r" = "reload";
        "${mod}+l" = lock;

        "${mod}+Shift+f" = "floating toggle";
        "${mod}+f" = "fullscreen toggle";
        "${mod}+j" = "layout toggle split";

        "${mod}+Left" = "focus left";
        "${mod}+Right" = "focus right";
        "${mod}+Up" = "focus up";
        "${mod}+Down" = "focus down";

        "${mod}+Shift+Left" = "move left";
        "${mod}+Shift+Right" = "move right";
        "${mod}+Shift+Up" = "move up";
        "${mod}+Shift+Down" = "move down";

        "${mod}+Ctrl+Left" = "exec ${workspace} prev";
        "${mod}+Ctrl+Right" = "exec ${workspace} next";
        "${mod}+Ctrl+Shift+Left" = "exec ${workspace} prev move";
        "${mod}+Ctrl+Shift+Right" = "exec ${workspace} next move";

        "XF86AudioMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        "XF86AudioLowerVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-";
        "XF86AudioRaiseVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%+ -l 1.0";
        "XF86MonBrightnessDown" = "exec brightnessctl s 1%-";
        "XF86MonBrightnessUp" = "exec brightnessctl s +1%";

        "Print" = "exec ${screenshot} area";
        "Shift+Print" = "exec ${screenshot} screen";
      };

      # bindswitches."lid:on".action = lock;
    };

    extraConfig = ''
      titlebar_padding 8 4
      title_align center
    '';
  };

  services.swayidle = {
    enable = true;
    events.before-sleep = "${lockBeforeSleep}";
  };
}
