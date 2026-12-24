{ lib, ... }:
let
  inherit (lib.filesystem) listFilesRecursive;
in
{
  flake = {
    nixosModules.default = {
      imports = lib.filter (lib.hasSuffix ".nix") (listFilesRecursive ./nixos);
    };
    homeModules.default = {
      imports = lib.filter (lib.hasSuffix ".nix") (listFilesRecursive ./home);
    };
  };
}
