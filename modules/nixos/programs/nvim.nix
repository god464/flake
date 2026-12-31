{ config, lib, ... }:
let
  cfg = config.programs.fish;
  inherit (lib) mkIf;
in
{
  config = mkIf cfg.enable {
    programs.neovim = {
      enable = true;
      vimAlias = true;
      viAlias = true;
      defaultEditor = true;
    };
    preservation.preserveAt."/persist".users.cl.directories = [
      ".cache/nvim"
      ".local/share/nvim"
      ".local/state/nvim"
      ".config/github-copilot"
      ".omp"
      ".claude"
      ".codex"
    ];
  };
}
