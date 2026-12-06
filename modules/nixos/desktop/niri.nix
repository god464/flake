{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf;
  cfg = config.desktop'.niri;
in
{
  imports = with inputs; [
    noctalia.nixosModules.default
    noctalia-greeter.nixosModules.default
    luciole.nixosModules.default
  ];
  options.desktop'.niri.enable = mkEnableOption "niri";
  config = mkIf cfg.enable {
    environment.systemPackages = [ pkgs.wl-clipboard-rs ];
    programs = {
      niri.enable = true;
      noctalia = {
        enable = true;
        recommendedServices.enable = true;
        systemd.enable = true;
      };
      luciole.enable = true;
    };
    services = {
      oo7.enable = true;
      displayManager.noctalia-greeter = {
        enable = true;
        passwordless-sync-users = [ "cl" ];
        settings.cursor = {
          theme = "Bibata-Modern-Classic";
          path = pkgs.bibata-cursors;
        };
      };
    };
  };
}
