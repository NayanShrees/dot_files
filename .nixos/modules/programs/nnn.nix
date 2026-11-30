{ config, pkgs, ... }:

{
  programs.nnn = {
    enable = true;
    options = {
      a = true;
      d = true;
      e = true;
      H = true;
      o = true;
      P = "p";
      T = "v";
      U = true;
    };
    bookmarks = {
      p = "${config.home.homeDirectory}/Projects";
    };
    plugins = {
      src = "${pkgs.nnn}/share/plugins";
      mappings.p = "preview-tui";
    };
  };
}
