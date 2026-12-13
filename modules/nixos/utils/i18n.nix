{
  pkgs,
  config,
  lib,
  ...
}:
let
  inherit (lib) mkIf;
  display = config.services.displayManager;
in
{
  config = lib.mkMerge [
    {
      time.timeZone = "Asia/Shanghai";
      i18n = {
        defaultLocale = "en_US.UTF-8";
        supportedLocales = [
          "en_US.UTF-8/UTF-8"
          "zh_CN.UTF-8/UTF-8"
        ];
        extraLocaleSettings = {
          LC_CTYPE = "zh_CN.UTF-8";
        };
        inputMethod = mkIf display.enable {
          enable = true;
          type = "fcitx5";
          fcitx5 = {
            waylandFrontend = true;
            addons = with pkgs; [
              qt6Packages.fcitx5-chinese-addons
              fcitx5-pinyin-zhwiki
              fcitx5-lua
              fcitx5-pinyin-moegirl
              catppuccin-fcitx5
            ];
          };
        };
      };
      console.useXkbConfig = true;
    }
    (mkIf display.enable {
      preservation.preserveAt."/persist".users.cl.directories = [ ".config/fcitx5" ];
    })
  ];
}
