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
        # /var/lib and /var/cache contain state from services without a module
        # in this repository, so they stay whole. Feature-specific state lives
        # in its own module and disappears when that module is disabled.
        directories = [
          "/var/lib"
          "/var/cache"
        ];
        # Default to bindmount for directories. symlink is reserved for single
        # files that must be created on the persistent volume (see preservation's
        # random-seed example); every entry below is a directory.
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
