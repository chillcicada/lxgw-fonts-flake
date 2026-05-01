{
  pkgs ? import <nixpkgs> { },
}:

rec {
  lxgw-fonts = pkgs.lib.recurseIntoAttrs (pkgs.callPackage ./package { });

  default = lxgw-fonts;
}
