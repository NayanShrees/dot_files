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
    extraPackages = [
      pkgs.fd
      pkgs.fzf
    ];
    plugins = {
      src = "${pkgs.nnn}/share/plugins";
      mappings = {
        e = "!hx .*";
        h = "!hx \"nnn\"*";
        f = "fzcd";
        o = "fzopen";
        p = "preview-tui";
      };
    };
  };
}
