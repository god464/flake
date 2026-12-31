{
  inputs,
  config,
  lib,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf;
  cfg = config.boot'.persist;
in
{
  imports = [ inputs.preservation.nixosModules.default ];
  options.boot'.persist.enable = mkEnableOption "persist";
  config = mkIf cfg.enable {
    boot.tmp.useTmpfs = true;
    preservation = {
      enable = true;
      preserveAt."/persist" = {
        directories = [
          "/var/lib"
          "/var/cache"
        ];
        users.cl.directories = [
          {
            directory = "persist";
            mode = "0700";
          }
          {
            directory = ".config/age";
            mode = "0700";
          }
          ".cache/pre-commit"
          ".cache/treefmt"
        ];
      };
    };
  };
}
