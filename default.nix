{
  pkgs ? import (import ./lon.nix).nixpkgs { },
}:
pkgs.callPackage ./pkgs/2B-hyfetch-motd/package.nix { }
