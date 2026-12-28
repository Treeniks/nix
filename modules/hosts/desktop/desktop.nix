{ treeniks, ... }:
let
  hostname = "matcha-nixos";
  system = "x86_64-linux";
in
{
  den.hosts.${system}.${hostname}.users.suteki = { };
  den.homes.${system}."suteki@${hostname}" = { };

  den.aspects."suteki@${hostname}" = {
    includes = [
      treeniks.suteki.gui
      treeniks.desktop-umbriel
    ];

    nixos = { pkgs, ... }: {
      imports = [ ./_hardware.nix ];

      boot.kernelPackages = pkgs.linuxPackages_latest;

      boot.extraModprobeConfig = ''
        options cfg80211 ieee80211_regdom=DE
      '';

      # cross compile the asahi install on laptop
      boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

      nixpkgs.config.rocmSupport = true;

      my.niri.extraIncludes = [ "~/nix/modules/hosts/desktop/desktop.kdl" ];
      services.displayManager.noctalia-greeter.settings.output.refresh_rate =
        "HDMI-A-1:120; DP-1:300; DP-2:143.980";

      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };

      hardware.xpadneo.enable = true;

      virtualisation.waydroid = {
        enable = true;
        package = pkgs.waydroid-nftables;
      };

      # only for uplay
      # networking.firewall.enable = false;
      # services.avahi = {
      #   enable = true;
      #   nssmdns4 = true;
      #   publish = {
      #     enable = true;
      #     userServices = true;
      #     domain = true;
      #   };
      # };

      programs = {
        # gamink
        steam = {
          enable = true;
          dedicatedServer.openFirewall = true;
          remotePlay.openFirewall = true;
          extraPackages = with pkgs; [
            gamescope
            gamemode
            SDL
            SDL2
            sdl3
            steam-run
          ];
          # manage with protonplus instead
          # extraCompatPackages = with pkgs; [
          #   proton-ge-bin
          #   dwproton-bin
          # ];
        };
        gamescope.enable = true;
        gamemode.enable = true;
      };

      environment.systemPackages = with pkgs; [
        # wsi layer for gamescope
        # otherwise HDR no worky
        gamescope-wsi

        (heroic.override {
          extraPkgs = pkgs': [
            pkgs'.gamescope
            pkgs'.gamemode
          ];
        })
        (lutris.override {
          extraPkgs = pkgs': [
            pkgs'.gamescope
            pkgs'.gamemode
          ];
        })
        steam-run
        wineWow64Packages.full
        protonplus
      ];

      # TODO lutris still relies on gtk2 for some reason
      # and gtk2 is being phased out
      # see https://github.com/NixOS/nixpkgs/issues/410814
      nixpkgs.config.problems.handlers."gtk+".broken = "warn";

      # NixOS's mesa drivers are quite monolithic and will in particular include the software "GPU" llvmpipe.
      # This "disables" llvmpipe in hopes of preventing Steam from shitting itself.
      # It probably does nothing though.
      #
      # `vulkaninfo --summary` however will now only show the real discrete GPU.
      environment.variables = {
        MESA_VK_DEVICE_SELECT = "1002:7550";
        MESA_VK_DEVICE_SELECT_FORCE_DEFAULT_DEVICE = "1";

        VK_DRIVER_FILES = "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json:/run/opengl-driver-32/share/vulkan/icd.d/radeon_icd.i686.json";
      };

      services.udev = {
        packages = [ pkgs.zsa-udev-rules ];
        # First Line: WLMouse
        # I think this one also requires the specific product id, either way it didn't work for me.
        # SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36a7", TAG+="uaccess"
        #
        # Second Line: Steam Frame
        # Dongle power save hurts streaming stability. Matched by driver so port doesn't matter.
        extraRules = ''
          SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36a7", MODE="0777"
          ACTION=="add", SUBSYSTEM=="net", ENV{ID_NET_DRIVER}=="rtw89_8852cu", RUN+="${pkgs.iw}/bin/iw dev %k set power_save off"
        '';
      };

      system.stateVersion = "26.05";
    };

    homeManager = { pkgs, ... }: {
      nixpkgs.config.rocmSupport = true;

      home.packages = with pkgs; [
        (import ./_animemode.nix { inherit pkgs; })
        (import ./_niri_global_keybinds.nix { inherit pkgs; })

        # NOTE: This app segfaults on wayland. To fix, start it once with x11:
        # XDG_SESSION_TYPE=x11 proton-mail
        # Subsequent starts will then work with wayland.
        # see https://github.com/NixOS/nixpkgs/issues/365156
        protonmail-desktop
        proton-pass
        spotify

        kdePackages.kdenlive
        # broky and I don't really need it
        # teamspeak6-client
        uxplay

        # game stuff
        archipelago
        olympus
        r2modman
        dolphin-emu
        protontricks
        poptracker
        lumafly
        cemu
        eden
        ryubing
        prismlauncher
        uzdoom

        godot

        claude-code
      ];

      programs = {
        obs-studio = {
          enable = true;
          plugins = with pkgs.obs-studio-plugins; [ obs-wayland-hotkeys ];
        };

        yazi.keymap = {
          mgr.prepend_keymap = [
            /*nixfmt:disable*/
            { on = [ "g" "m" ]; run = "cd /mnt"; desc = "Go /mnt"; }
            { on = [ "g" "q" ]; run = "cd /mnt/q"; desc = "Go /mnt/q"; }
            /*nixfmt:enable*/
          ];
        };

        mangohud = {
          enable = true;
          settings = {
            legacy_layout = false;

            font_size = 32;
            # TODO test if this even works
            font_file = "${pkgs.maple-mono.variable}/share/fonts/truetype/MapleMono[wght].ttf";
            text_outline = true;
            text_outline_color = 000000;
            text_outline_thickness = 1;

            horizontal = true;
            background_alpha = 0;
            horizontal_stretch = 0;
            position = "top-left";
            hud_compact = true;
            round_corners = 16;

            fps = true;
            frame_timing = true;
            cpu_stats = true;
            gpu_stats = true;
            # resolution = true

            text_color = "ffffff";

            engine_color = "f38ba8";
            frametime_color = "fab387";

            cpu_color = "89b4fa";
            gpu_color = "a6e3a1";
            horizontal_separator_color = "29263c";
            background_color = "15141b";
          };
        };
      };

      gtk.gtk3.bookmarks = [
        "file:///mnt/d d"
        "file:///mnt/e e"
        "file:///mnt/f f"
        "file:///mnt/q q"
        "file:///home/suteki/Games Games"
        "file:///home/suteki/.local/share/Archipelago Archipelago"
      ];

      home.stateVersion = "26.05";
    };
  };
}
