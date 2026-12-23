{ inputs, treeniks, ... }:
{
  treeniks.common = {
    includes = [ treeniks.nixpkgs-alts ];

    nixos = {
      imports = [
        # use determinate nix
        # https://docs.determinate.systems/guides/advanced-installation/#nixos
        inputs.determinate.nixosModules.default
      ];

      nix.settings = {
        fallback = true;
        connect-timeout = 10;
        download-attempts = 2;
      };

      nixpkgs.config.allowUnfree = true;

      networking.networkmanager.enable = true;

      time.timeZone = "Europe/Berlin";
      i18n.defaultLocale = "en_US.UTF-8";
      services.xserver.xkb.layout = "us";

      documentation = {
        # enables the bottom three
        dev.enable = true;

        # these are enabled by default
        man.enable = true;
        info.enable = true;
        doc.enable = true;
      };
    };

    homeManager = {
      programs.home-manager.enable = true;
      nixpkgs.config.allowUnfree = true;

      xdg.userDirs.createDirectories = true;
      xdg.userDirs.enable = true;
    };
  };

  treeniks.common.gui = {
    nixos = { pkgs, ... }: {
      hardware.bluetooth.enable = true;
      services.blueman.enable = true;
      services.printing.enable = true;
      services.libinput.enable = true;

      hardware.opentabletdriver.enable = true;
      hardware.uinput.enable = true;
      boot.kernelModules = [ "uinput" ];

      programs.dconf.enable = true;

      services.flatpak.enable = true;

      security.polkit.enable = true;

      environment.sessionVariables = {
        NIXOS_OZONE_WL = "1";
      };

      programs.xwayland.enable = true;
      services.desktopManager.plasma6.enable = true;

      # cosmic sets qt.platformTheme = mkDefault "qt5ct", which exports QT_QPA_PLATFORMTHEME system-wide and breaks Plasma's theming
      # qt.platformTheme = null;
      # services.desktopManager.cosmic.enable = true;

      # programs.hyprland.enable = true;

      programs.nix-ld = {
        enable = true;
        libraries = [
          pkgs.libxkbcommon
          pkgs.libGL
          pkgs.vulkan-loader
          pkgs.wayland
          pkgs.fontconfig
        ];
      };
    };

    homeManager = {
      # make brave use basic password store to avoid issues with switching
      # between different desktop environments
      xdg.desktopEntries."brave-browser" = {
        name = "Brave";
        exec = "brave --password-store=basic %U";
        terminal = false;
        icon = "brave-browser";
        categories = [
          "Network"
          "WebBrowser"
        ];
      };

      gtk.gtk3.bookmarks = [
        "file:///home/suteki/Documents Documents"
        "file:///home/suteki/Downloads Downloads"
      ];
    };
  };
}
