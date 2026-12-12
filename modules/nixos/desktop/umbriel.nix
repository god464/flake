{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf;
  cfg = config.desktop'.umbriel;
in
{
  imports = [ inputs.umbriel.nixosModules.default ];
  options.desktop'.umbriel.enable = mkEnableOption "umbriel";
  config = mkIf cfg.enable {
    environment.systemPackages = [ pkgs.wl-clipboard-rs ];
    programs = {
      umbriel.enable = true;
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
