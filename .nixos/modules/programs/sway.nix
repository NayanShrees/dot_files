{
  config,
  lib,
  pkgs,
  ...
}:
let
  mod = "Mod4";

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
        "*".bg = "${../../wallpapers/1661820092586992.jpg} fill";
        "eDP-1".scale = "1.5";
      };

      input = {
        "type:keyboard".xkb_layout = "gb";
        "type:touchpad" = {
          tap = "enabled";
          natural_scroll = "enabled";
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
      };

      # bindswitches."lid:on".action = lock;
    };
  };

  services.swayidle = {
    enable = true;
    events.before-sleep = "${lockBeforeSleep}";
  };
}
