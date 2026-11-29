{ osConfig, lib, ... }:
let
  cfg = osConfig.programs.fish;
in
{
  config = lib.mkIf cfg.enable {
    programs.starship = {
      enable = true;
      validateFiles.config = true;
      settings.vcs.order = [
        "jj"
        "git"
        "hg"
        "pijul"
        "fossil"
      ];
    };
  };
}
