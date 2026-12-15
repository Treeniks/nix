{ inputs, self, ... }:
{
  treeniks.neovim.homeManager = {
    imports = [
      self.wrappers.neovim.install
      self.wrappers.neovim-nightly.install
    ];

    wrappers.neovim = {
      enable = true;
      # make neovim hot reload the lua config
      # installing packages etc. is still an hms
      settings.config_directory = "/home/suteki/nix/modules/components/nvim/";
    };

    wrappers.neovim-nightly = {
      enable = true;
      settings.config_directory = "/home/suteki/nix/modules/components/nvim/";
    };
  };

  flake.wrappers.neovim =
    {
      pkgs,
      lib,
      wlib,
      ...
    }:
    {
      imports = [ wlib.wrapperModules.neovim ];

      settings.config_directory = lib.mkDefault ./.;

      hosts.neovide.nvim-host.enable = true;

      specs.general.data = with pkgs.vimPlugins; [
        nvim-surround
        yazi-nvim
        neogit
        direnv-vim
        oil-nvim
        hydra-nvim
        octo-nvim
      ];

      specs.themes = {
        data = with pkgs.vimPlugins; [
          catppuccin-nvim
          rose-pine
          tokyonight-nvim
          # doesn't build because of this module
          # but the module never loads in practice, so we can just ignore it
          (nightfox-nvim.overrideAttrs { nvimSkipModules = "nightfox.lib.vim.init"; })
          everforest
          kanagawa-nvim
          material-nvim
          monokai-pro-nvim
          dracula-nvim
          oxocarbon-nvim
          fleet-theme-nvim
        ];
      };

      # for complete manual treesitter grammar install:
      specs.treesitter-manual.data =
        let
          mkTS =
            lang: grammar:
            pkgs.runCommand "ts-${lang}-nvim" { } ''
              mkdir -p $out/parser
              mkdir -p $out/queries/${lang}

              cp ${grammar}/parser $out/parser/${lang}.so
              cp -r ${grammar}/queries/* $out/queries/${lang}/
            '';
        in
        [
          (mkTS "styx" (
            pkgs.tree-sitter.buildGrammar {
              language = "styx";
              version = "";
              src = pkgs.fetchFromGitHub {
                owner = "facet-rs";
                repo = "facet";
                rev = "893e3733fde7bc27f5c3323120ffe4d3fbd79295";
                hash = "sha256-jHJclM9wRIOXa1D+5jzRjBY9I82NLdTBLobqh7HhLI0=";
              };
              location = "tree-sitter-styx";
            }
          ))
        ];

      specs.treesitter.data = with pkgs.vimPlugins; [
        nvim-treesitter.withAllGrammars
        nvim-treesitter-textobjects
      ];

      specs.telescope.data = with pkgs.vimPlugins; [
        telescope-nvim
        telescope-ui-select-nvim
      ];

      specs.mini.data = with pkgs.vimPlugins; [ mini-nvim ];

      specs.lsp.data = with pkgs.vimPlugins; [
        nvim-lspconfig
        blink-cmp
        lazydev-nvim
        vim-rhai
      ];

      runtimePkgs = with pkgs; [
        rust-analyzer
        nixfmt
        nixd
        lua-language-server
        vscode-langservers-extracted
        clang-tools
      ];
    };

  flake.wrappers.neovim-nightly = { pkgs, ... }: {
    imports = [ self.wrapperModules.neovim ];
    binName = "nvim-nightly";
    package = inputs.neovim-nightly.packages.${pkgs.stdenv.hostPlatform.system}.default;
    # avoid overlap with normal neovim
    settings.dont_link = true;
  };
}
