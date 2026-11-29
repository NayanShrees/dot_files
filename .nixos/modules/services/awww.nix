{ config, lib, ... }:

{
  services.awww.enable = true;
  systemd.user.services.awww.Service = {
    Type = "notify";
    ExecStartPost = "${lib.getExe config.services.awww.package} img ${../../wallpapers/1661820092586992.jpg}";
  };
}
