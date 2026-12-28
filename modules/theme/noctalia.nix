{ treeniks, ... }:
{
  treeniks.theme.noctalia.includes = [
    treeniks.umbriel.noctalia
    treeniks.luciole.noctalia
    treeniks.niri.noctalia
    treeniks.gtk.noctalia
    treeniks.qt.noctalia
    treeniks.fuzzel.noctalia
    treeniks.kitty.noctalia
    treeniks.yazi.noctalia
    treeniks.btop.noctalia
  ];

  treeniks.umbriel.noctalia.homeManager = {
    programs.noctalia.settings.theme.templates.builtin_ids = [ "umbriel" ];
    programs.umbriel.settings.include.optional.files = [ "~/.config/umbriel/noctalia.toml" ];
  };

  treeniks.luciole.noctalia.homeManager = {
    programs.noctalia.settings.theme.templates.builtin_ids = [ "luciole" ];
  };

  treeniks.niri.noctalia = {
    nixos = {
      wrappers.niri.extraSettings = [
        {
          include = [
            { optional = true; }
            "~/.config/niri/noctalia.kdl"
          ];
        }
      ];
    };

    homeManager = {
      programs.noctalia.settings.theme.templates.builtin_ids = [ "niri" ];
    };
  };

  treeniks.gtk.noctalia.homeManager = { pkgs, ... }: {
    programs.noctalia.settings.theme.templates.builtin_ids = [
      "gtk3"
      "gtk4"
    ];

    gtk = {
      enable = true;
      theme = {
        name = "adw-gtk3";
        package = pkgs.adw-gtk3;
      };
    };
  };

  treeniks.qt.noctalia.homeManager = { pkgs, ... }: {
    programs.noctalia.settings.theme.templates.builtin_ids = [ "qt" ];
    home.packages = [ pkgs.kdePackages.qt6ct ];

    qt = {
      enable = true;

      # # This effectively does nothing once the platform theme is set to qt6ct, as qt6ct controls it at that point.
      # style.name = "Breeze";

      # # TODO: We set QT_QPA_PLATFORMTHEME to "qt6ct" manually instead.
      # # We currently do that in niri/umbriel configs but that's not ideal.
      # # We don't want to do this system-wide though as that breaks plasma.
      # platformTheme.name = "qt6ct";

      qt6ctSettings = {
        Appearance = {
          style = "Breeze";
          custom_palette = true;
          color_scheme_path = "~/.config/qt6ct/colors/noctalia.conf";
          icon_theme = "Papirus-Dark";
          standard_dialogs = "xdgdesktopportal";
        };
      };
    };

  };

  treeniks.fuzzel.noctalia.homeManager = {
    programs.noctalia.settings.theme.templates.community_ids = [ "fuzzel" ];
    wrappers.fuzzel.settings.main.include = "~/.config/fuzzel/themes/noctalia";
  };

  treeniks.kitty.noctalia.homeManager = { lib, ... }: {
    programs.noctalia.settings.theme.templates.builtin_ids = [ "kitty" ];
    wrappers.kitty.themeFile = lib.mkForce null;
    wrappers.kitty.settings.include = "~/.config/kitty/themes/noctalia.conf";
  };

  treeniks.yazi.noctalia.homeManager = { lib, ... }: {
    programs.noctalia.settings.theme.templates.community_ids = [ "yazi" ];
    catppuccin.yazi.enable = lib.mkForce false;
    programs.yazi.theme.flavor = {
      dark = "noctalia";
      light = "noctalia";
    };
  };

  treeniks.btop.noctalia.homeManager = {
    programs.noctalia.settings.theme.templates.builtin_ids = [ "btop" ];
  };
}
