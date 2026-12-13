{ config, lib, ... }:
let
  cfg = config.web'.app.linkwarden;
  inherit (lib) mkEnableOption mkIf;
in
{
  options.web'.app.linkwarden.enable = mkEnableOption "linkwarden";
  config = mkIf cfg.enable {
    vaultix.secrets.nextauth_key = { };
    services = {
      linkwarden = {
        enable = true;
        secretFiles = {
          NEXTAUTH_SECRET = config.vaultix.secrets.nextauth_key.path;
          MEILI_MASTER_KEY = config.vaultix.secrets.master_key.path;
        };
      };
      nginx.virtualHosts.localhost.locations."/".proxyPass = "http://localhost:3000/";
    };
  };
}
