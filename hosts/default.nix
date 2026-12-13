{
  inputs,
  withSystem,
  config,
  lib,
  self,
  ...
}:
{
  flake = {
    vaultix = {
      # `hosts/server` is kept as an archive and is intentionally not evaluated.
      nodes = { inherit (self.nixosConfigurations) laptop; };
      identity = "/home/cl/.config/age/keys.txt";
    };
    nixosConfigurations =
      let
        inherit (inputs)
          disko
          vaultix
          nixos-facter-modules
          nixpkgs
          ;
        commonModules = [
          disko.nixosModules.disko
          vaultix.nixosModules.default
          nixos-facter-modules.nixosModules.facter
          config.flake.nixosModules.default
          (
            { config, lib, ... }:
            lib.mkIf (config.hardware.facter.report ? system) {
              nixpkgs.pkgs = withSystem config.hardware.facter.report.system ({ pkgs, ... }: pkgs);
            }
          )
        ];
        mkNixosConfig =
          host:
          nixpkgs.lib.nixosSystem {
            specialArgs = {
              inherit inputs;
              topcfg = config;
            };
            modules = commonModules ++ [ ./${host} ];
          };
      in
      lib.genAttrs [ "laptop" ] mkNixosConfig
      // {
        iso = nixpkgs.lib.nixosSystem {
          modules = [ ./iso ];
          specialArgs = { inherit inputs; };
        };
        minimal = nixpkgs.lib.nixosSystem {
          modules = [ ./minimal ];
          specialArgs = { inherit inputs; };
        };
      };
  };
}
