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
      session_log = "/dev/null";

      full_color = false;
      fg = "0x40000008";
      border_fg = "0x00000004";
      error_fg = "0x41000002";
      cmatrix_fg = "0x00000003";
      cmatrix_head_col = "0x41000008";
    };
  };
}
