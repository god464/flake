{ config, lib, ... }:
let
  cfg = config.web'.search.meilisearch;
  inherit (lib) mkEnableOption;
in
{
  options.web'.search.meilisearch.enable = mkEnableOption "meilisearch";
  config = lib.mkIf cfg.enable {
    vaultix.secrets.master_key = { };
    services.meilisearch = {
      enable = true;
      masterKeyFile = config.vaultix.secrets.master_key.path;
    };
  };
}
