{
  treeniks.desktop-umbriel = {
    homeManager = { pkgs, lib, ... }: {
      nixpkgs.overlays = [
        (final: prev: {
          animemode-umbriel = final.writeScriptBin "animemode-umbriel" ''
            #!${final.fish}/bin/fish
            switch $argv[1]
              case on
                noctalia msg nightlight-disable

                umbriel msg output-disable DP-1
                umbriel msg output-disable DP-2
              case off
                umbriel msg output-enable DP-1
                umbriel msg output-enable DP-2

                noctalia msg nightlight-enable
            end
          '';
        })
      ];

      home.packages = [ pkgs.animemode-umbriel ];

      programs.umbriel.settings = {
        output = {
          # TV
          HDMI-A-1 = {
            mode = "3840x2160@120";
            position = [
              0
              150
            ];
            scale = 1.5;
            vrr = "fullscreen";

            bit_depth = 10;
            hdr = "auto";
          };

          # Main Monitor
          DP-1 = {
            mode = "2560x1440@300";
            position = [
              2560
              0
            ];
            scale = 1;
            vrr = "fullscreen";
          };

          # Side Monitor
          DP-2 = {
            mode = "1920x1080@143.980";
            position = [
              5120
              150
            ];
            scale = 1;
            vrr = "fullscreen";
          };
        };

        keybinds =
          let
            norepeat = action: {
              inherit action;
              repeat = false;
            };
          in
          {
            "Mod+Shift+A" = norepeat "spawn ${lib.getExe pkgs.animemode-umbriel} on";
            "Mod+Shift+Z" = norepeat "spawn ${lib.getExe pkgs.animemode-umbriel} off";
          };
      };
    };
  };
}
