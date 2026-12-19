{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib)
    types
    mkOption
    mkDefault
    mkIf
    ;
  hasDisplay = config.services.displayManager.enable;
  mkListOfStr = mkOption {
    type = types.listOf types.str;
    default = [ ];
  };
  cfg = config.boot'.boot;
in
{
  imports = [ inputs.lanzaboote.nixosModules.lanzaboote ];
  options.boot'.boot = {
    para = mkListOfStr;
    availableKernelModules = mkListOfStr;
    supportedFilesystems = mkListOfStr;
    kernelModules = mkListOfStr;
  };
  config = {
    boot = {
      initrd = {
        inherit (cfg) supportedFilesystems availableKernelModules;
      };
      inherit (cfg) kernelModules;
      enableContainers = false;
      kernelPackages = pkgs.linuxPackages_latest;
      loader = {
        efi.canTouchEfiVariables = true;
        systemd-boot = {
          enable = !hasDisplay;
          editor = false;
        };
      };
      lanzaboote = {
        enable = true;
        pkiBundle = "/var/lib/sbctl";
        configurationLimit = 4;
        autoGenerateKeys.enable = true;
        autoEnrollKeys = {
          enable = true;
          includeFirmwareBuiltinKeys = true;
        };
        measuredBoot = {
          enable = true;
          pcrs = [
            0
            4
            7
          ];
        };
      };
      tmp.useTmpfs = true;
      plymouth.enable = hasDisplay;
      consoleLogLevel = mkIf hasDisplay 0;
      kernelParams = mkIf hasDisplay (
        cfg.para
        ++ [
          "quiet"
          "splash"
        ]
      );
    };
    zramSwap.enable = true;
    services.btrfs.autoScrub.enable = mkDefault true;
  };
}
