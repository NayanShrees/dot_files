{ config, lib, ... }:
let
  alacritty = lib.getExe config.programs.alacritty.package;
  btop = lib.getExe config.programs.btop.package;
  helix = lib.getExe config.programs.helix.package;
  tmux = lib.getExe config.programs.tmux.package;
  nnn = lib.getExe config.programs.nnn.finalPackage;
in
{
  xdg = {
    enable = true;
    userDirs = {
      enable = true;
      createDirectories = true;
      desktop = "${config.home.homeDirectory}/Desktop";
      documents = "${config.home.homeDirectory}/Documents";
      download = "${config.home.homeDirectory}/Downloads";
      music = "${config.home.homeDirectory}/Music";
      pictures = "${config.home.homeDirectory}/Pictures";
      projects = "${config.home.homeDirectory}/Projects";
      videos = "${config.home.homeDirectory}/Videos";
    };

    desktopEntries = {
      Alacritty = {
        name = "Terminal";
        genericName = "Terminal";
        icon = "terminal";
        exec = "${alacritty}";
      };

      btop = {
        name = "btop";
        exec = "${btop}";
        terminal = true;
        noDisplay = true;
      };

      Helix = {
        name = "Helix";
        exec = "${helix} %F";
        terminal = true;
        noDisplay = true;
      };

      nnn = {
        name = "nnn";
        genericName = "File Manager";
        comment = "File Manager";
        exec = "${alacritty} -e ${tmux} new-session ${nnn} %f";
        icon = "system-file-manager";
        mimeType = [ "inode/directory" ];
        categories = [
          "System"
          "FileTools"
          "FileManager"
        ];
      };
    };
  };
}
