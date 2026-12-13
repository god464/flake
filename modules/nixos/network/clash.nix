{ config, lib, ... }:
let
  cfg = config.network'.clash;
  inherit (lib) mkEnableOption mkIf;
in
{
  options.network'.clash.enable = mkEnableOption "clash";
  config = mkIf cfg.enable {
    programs.clash-verge = {
      enable = true;
      serviceMode = true;
      tunMode = true;
      group = "wheel";
    };
    preservation.preserveAt."/persist".users.cl.directories = [
      ".local/share/io.github.clash-verge-rev.clash-verge-rev"
      ".cache/io.github.clash-verge-rev.clash-verge-rev"
    ];
  };
}
