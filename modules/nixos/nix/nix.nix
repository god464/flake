{ config, lib, ... }:
let
  cfg = config.nix'.nix;
  inherit (lib) types mkOption mkAfter;
in
{
  options.nix'.nix = {
    cache = mkOption {
      default = [ ];
      type = types.listOf types.str;
    };
    trustKeys = mkOption {
      default = [ ];
      type = types.listOf types.str;
    };
  };
  config = {
    preservation.preserveAt."/persist".users.cl.directories = [
      ".cache/nix"
      ".local/share/nix"
      ".local/state/nix"
    ];
    nix = {
      sshServe.enable = true;
      channel.enable = false;
      settings = {
        auto-optimise-store = true;
        experimental-features = [
          "auto-allocate-uids"
          "cgroups"
          "nix-command"
          "flakes"
        ];
        substituters = mkAfter (
          cfg.cache
          ++ [
            "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
            "https://mirrors.ustc.edu.cn/nix-channels/store"
            "https://nix-community.cachix.org"
            "https://cache.numtide.com"
            "https://fufu.cachix.org"
            "https://noctalia.cachix.org"
            "https://devenv.cachix.org"
          ]
        );
        trusted-public-keys = mkAfter (
          cfg.trustKeys
          ++ [
            "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
            "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
            "fufu.cachix.org-1:7p7+pGjJ8HdJGF+v0mp10BIUjBW8n+HU9iiLW9VgXrk="
            "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
            "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw="
          ]
        );
        trusted-users = [ "@wheel" ];
        builders-use-substitutes = true;
        auto-allocate-uids = true;
        use-cgroups = true;
        use-xdg-base-directories = true;
      };
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 1w";
      };
    };
  };
}
