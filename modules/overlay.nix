{ inputs, self, ... }:
{
  # this overlay exists so I can easily "downgrade" apps whenever latest nixpkgs-unstable acts up
  flake.overlays.nixpkgs-alts =
    final: prev:
    let
      pkgs-weekly = (import inputs.nixpkgs-weekly { system = final.stdenv.hostPlatform.system; });
      pkgs-stable = (import inputs.nixpkgs-stable { system = final.stdenv.hostPlatform.system; });
    in
    {
      # filen-desktop broky otherwise
      filen-desktop = prev.filen-desktop.override { electron = final.electron_43; };

      inherit (pkgs-weekly)
        # filen-desktop
        ;
      inherit (pkgs-stable)
        # https://github.com/NixOS/nixpkgs/pull/607213
        proton-vpn
        # brave
        # brave-origin
        ;
    };

  treeniks.nixpkgs-alts = {
    nixos.nixpkgs.overlays = [ self.overlays.nixpkgs-alts ];
    homeManager.nixpkgs.overlays = [ self.overlays.nixpkgs-alts ];
  };
}
