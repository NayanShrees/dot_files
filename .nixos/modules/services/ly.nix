{ pkgs, ... }:
{
  services.displayManager.ly = {
    enable = true;
    x11Support = false;
    settings = {
      animation = "matrix";
      xinitrc = "null";
      xsessions = "null";
      clock = "%A %-d %B %Y - %H:%M:%S";
      bigclock = "en";
      numlock = true;
      clear_password = true;
      custom_sessions = "${pkgs.emptyDirectory}";
      hide_keyboard_locks = true;
      hide_version_string = true;
    };
  };
}
