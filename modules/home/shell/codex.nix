{
  osConfig,
  lib,
  pkgs,
  ...
}:
let
  cfg = osConfig.programs.fish;
in
{
  config = lib.mkIf cfg.enable {
    programs.codex = {
      enable = true;
      package = pkgs.llm-agents.codex;
      mutableSettings = true;
    };
  };
}
