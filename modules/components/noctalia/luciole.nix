{ inputs, ... }: {
  treeniks.luciole = {
    nixos = {
      services.gvfs.enable = true;
    };

    homeManager = { pkgs, ... }: {
      imports = [ inputs.luciole.homeModules.default ];
      programs.luciole = {
        enable = true;
        # use luciole from nixpkgs
        package = pkgs.luciole;

        settings = {
          browser = {
            show_hidden = true;
            terminal_command = "kitty";
            typing_mode = "typeahead";
            view_mode = "list";
          };
        };
      };
    };
  };
}
