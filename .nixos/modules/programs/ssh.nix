{ ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        ServerAliveInterval = 60;

        ControlMaster = "auto";
        ControlPath = "~/.ssh/master-%C";
        ControlPersist = "10m";

        IdentitiesOnly = true;
        IdentityFile = "~/.ssh/id_ed25519";
      };

      matrix = {
        Hostname = "chett.ing";
        User = "nayan";
      };

      webserver = {
        Hostname = "nayanshrees.com";
        User = "nayan";
      };
    };
  };
}
