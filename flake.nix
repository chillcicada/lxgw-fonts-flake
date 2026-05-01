{
  description = "Nix Flake for LXGW Fonts";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      inherit (nixpkgs.lib) systems genAttrs;

      forAllSystems = genAttrs systems.flakeExposed;
    in
    {
      overlays.default = final: prev: { lxgw-fonts = (import ./default.nix { inherit final; }).default; };

      packages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        (import ./default.nix { inherit pkgs; })
      );
    };
}
