{
  treeniks.common.pkgs = {
    nixos = { pkgs, ... }: {
      programs = {
        firejail.enable = true;
        nix-index.enable = true;
      };

      environment.systemPackages = with pkgs; [
        man-pages
        man-pages-posix
        exfatprogs
      ];
    };

    homeManager = { pkgs, ... }: {
      programs = {
        bat.enable = true;
        eza.enable = true;

        starship.enable = true;
        zoxide = {
          enable = true;
          enableFishIntegration = true;
          options = [ "--cmd d" ];
        };

        btop.enable = true;

        direnv = {
          enable = true;
          enableFishIntegration = true;
          nix-direnv.enable = true;
        };
      };

      programs.aerc.enable = true;
      catppuccin.aerc.enable = true;

      home.packages = with pkgs; [
        # llvm
        llvm
        (lib.hiPrio clang) # take prio over gcc
        clang-tools
        lld
        lldb

        # dev (tools)
        # not with programs.git as I don't want the gitconfig set through nix (for now)
        git
        taplo
        pre-commit
        gnumake
        just

        # dev (languages)
        gcc
        gdb
        tree-sitter
        deno
        mono
        nodejs
        (python3.withPackages (
          python-pkgs: with python-pkgs; [
            requests
            dbus
            pip
          ]
        ))
        julia
        pandoc

        # ocaml
        opam
        autoconf
        mercurial
        rsync
        which

        # nix
        nixfmt
        nixd

        # rust
        rustup
        cargo-edit
        cargo-flamegraph
        mdbook

        # cli
        killall
        wget
        ripgrep
        ouch
        sd
        fzf
        net-tools
        usbutils
        tree
        jq
        file
        dust
        tealdeer
        # cli media
        ffmpeg
        yt-dlp
        mkvtoolnix
        imagemagick

        # tui
        gitu
        tokei

        # TeX/typst
        texliveFull
        inkscape # used by tex's svg package
        typst

        # misc
        proton-vpn-cli
        nix-output-monitor
      ];
    };
  };

  treeniks.common.pkgs.gui.homeManager = { inputs', pkgs, ... }: {
    programs = {
      neovide.enable = true;
      obsidian.enable = true;
    };

    home.packages = with pkgs; [
      emacs-pgtk

      # debug stuff
      vulkan-tools
      sdl-jstest # testing joysticks with sdl

      # wayland tools
      wl-clipboard-rs
      xwininfo
      hyprpicker
      wtype

      # audio
      pavucontrol
      coppwr

      # browsers
      brave
      brave-origin
      thunderbird

      # gnome apps
      nautilus
      file-roller
      eog
      gnome-font-viewer
      evince
      gimp

      # proton
      proton-vpn
      # other proton stuff is system specific
      # as it's not available on arm currently

      # misc
      qbittorrent
      signal-desktop
      eduvpn-client
      appimage-run
      gparted
      filen-desktop
      ntfsprogs
      ghostty

      inputs'.chameleos.packages.chameleos
    ];
  };
}
