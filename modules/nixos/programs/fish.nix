{ config, lib, ... }:
let
  cfg = config.programs'.fish;
  inherit (lib) mkEnableOption mkIf;
in
{
  options.programs'.fish.enable = mkEnableOption "fish";
  config = mkIf cfg.enable {
    programs.fish = {
      enable = true;
      useBabelfish = true;
    };
    preservation.preserveAt."/persist".users.cl.directories = [
      ".local/share/fish"
      ".cache/bat"
      ".local/share/zoxide"
      ".local/share/direnv"
      ".config/gh"
    ];
  };
}
