{ config, lib, ... }:
let
  inherit (lib) mkEnableOption mkIf;
  cfg = config.programs'.zen;
in
{
  options.programs'.zen.enable = mkEnableOption "zen";
  config = mkIf cfg.enable {
    preservation.preserveAt."/persist".users.cl.directories = [ ".config/zen" ];
  };
}
