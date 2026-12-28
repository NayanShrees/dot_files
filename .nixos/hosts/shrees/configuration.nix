{
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/services/logiops.nix
    ../../modules/services/ly.nix
    ../../modules/services/thermald.nix
    ../../modules/services/tlp.nix
  ];

  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        editor = false;
        configurationLimit = 10;
      };
      efi.canTouchEfiVariables = true;
    };
    consoleLogLevel = 3;
    kernelPackages = pkgs.linuxPackages_latest;
    kernelParams = [
      "quiet"
      "loglevel=3"
      "udev.log_level=3"
      "rd.udev.log_level=3"
    ];
    kernel.sysctl = {
      "kernel.dmesg_restrict" = 1;
      "kernel.kptr_restrict" = 2;
    };
    initrd.luks.devices."cryptroot".crypttabExtraOpts = [ "password-echo=no" ];
  };

  networking = {
    hostName = "shrees";
    modemmanager.enable = false;
    networkmanager = {
      enable = true;
      wifi.macAddress = "stable-ssid";
    };
    nftables.enable = true;
  };

  time.timeZone = "Europe/London";

  i18n = {
    defaultLocale = "en_GB.UTF-8";
    extraLocales = [
      "en_US.UTF-8/UTF-8"
    ];
  };

  console = {
    keyMap = "uk";
  };

  systemd.sleep.settings.Sleep.AllowSuspend = "yes";

  security = {
    sudo.enable = false;
    doas = {
      enable = true;
      extraRules = [
        {
          users = [ "nayan" ];
          keepEnv = true;
          persist = true;
        }
      ];
    };
    pam.services.hyprlock = { };
    protectKernelImage = true;
    rtkit.enable = true;
  };

  services = {
    pipewire.enable = true;
    fwupd.enable = true;
    hardware.bolt.enable = true;
    libinput.enable = true;
    pcscd.enable = true;
    resolved = {
      enable = true;
      settings.Resolve = {
        DNSOverTLS = "opportunistic";
        LLMNR = false;
      };
    };
    openssh = {
      enable = true;
      settings = {
        AllowUsers = [ "nayan" ];
        KbdInteractiveAuthentication = false;
        PasswordAuthentication = false;
        PermitRootLogin = "no";
      };
    };
    udev.packages = [ pkgs.trezor-udev-rules ];
    udisks2.enable = true;
    xserver.xkb = {
      layout = "gb";
      variant = "";
      options = "";
    };
  };

  programs = {
    sway = {
      enable = true;
      xwayland.enable = false;
      extraPackages = [ ];
    };
    dconf.enable = true;
    firefox.enable = false;
    fish.enable = true;
    bash.enable = false;
    nano.enable = false;
  };

  documentation.nixos.enable = false;

  users.users.nayan = {
    isNormalUser = true;
    shell = pkgs.fish;
    description = "Nayan Shrees";
    extraGroups = [
      "networkmanager"
    ];
  };

  environment = {
    sessionVariables.NIXOS_OZONE_WL = "1";
    systemPackages = [
      pkgs.clang
      pkgs.gcc
      pkgs.git
      pkgs.grim
      pkgs.helix
      pkgs.rustup
      pkgs.slurp
      pkgs.tmux
      pkgs.wl-clipboard
    ];
  };

  fonts = {
    fontconfig = {
      enable = true;
      defaultFonts = {
        serif = [ "Comic Code Ligatures" ];
        sansSerif = [ "Comic Code Ligatures" ];
        monospace = [ "Comic Code Ligatures" ];
      };
    };
    packages = [
      pkgs.nerd-fonts.fira-code
    ];
  };

  hardware = {
    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          Privacy = "device";
        };
      };
    };
    graphics.extraPackages = [ pkgs.intel-media-driver ];
  };

  nix = {
    settings = {
      allowed-users = [ "nayan" ];
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
    optimise.automatic = true;
    gc = {
      automatic = true;
      options = "--delete-older-than 14d";
    };
  };

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.05";
}
