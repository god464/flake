{ osConfig, lib, ... }:
let
  cfg = osConfig.programs.umbriel;
in
{
  config = lib.mkIf cfg.enable {
    programs.umbriel = {
      enable = true;
      settings = {
        general.show_cheatsheet = false;
        input = {
          keyboard = {
            layout = "us";
            options = "caps:escape";
          };
          touchpad = {
            tap = true;
            natural_scroll = true;
            tap_and_drag = true;
            accel_profile = "adaptive";
          };
        };
        output."eDP-1" = {
          mode = "1920x1080@60";
          scale = 1.25;
        };
        appearance.border_width = 2;
        layout = {
          gap = 10;
          extent_presets = [
            0.333333
            0.5
            0.666667
          ];
        };
        layout.scrolling.default_extent_fraction = 0.5;
        window_rule = [
          {
            match = {
              app_id = "firefox$";
              title = "^Picture-in-Picture$";
            };
            default_floating = true;
            default_maximize = false;
          }
          {
            match.app_id = "^org[.]gnome[.]World[.]Secrets$";
            block_capture = true;
          }
        ];
        keybinds = {
          "Mod+Shift+Slash" = "cheatsheet-open";
          "Mod+Return" = "spawn ghostty";
          "Mod+Space" = "spawn noctalia msg panel-toggle launcher";
          "Mod+Escape" = "spawn noctalia msg session lock";
          "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
          "XF86AudioRaiseVolume" = {
            action = "spawn noctalia msg volume-up";
            allow_when_locked = true;
          };
          "XF86AudioLowerVolume" = {
            action = "spawn noctalia msg volume-down";
            allow_when_locked = true;
          };
          "XF86AudioMute" = {
            action = "spawn noctalia msg volume-mute";
            allow_when_locked = true;
            repeat = false;
          };
          "XF86MonBrightnessUp" = {
            action = "spawn noctalia msg brightness-up";
            allow_when_locked = true;
          };
          "XF86MonBrightnessDown" = {
            action = "spawn noctalia msg brightness-down";
            allow_when_locked = true;
          };
          "Mod+O" = "overview-toggle";
          "Mod+Q" = "window-close";
          "Mod+H" = "window-focus-left";
          "Mod+L" = "window-focus-right";
          "Mod+J" = "window-focus-down";
          "Mod+K" = "window-focus-up";
          "Mod+Shift+H" = "column-move-left";
          "Mod+Shift+L" = "column-move-right";
          "Mod+Shift+K" = "window-move-up";
          "Mod+Shift+J" = "window-move-down";
          "Mod+Comma" = "window-consume-or-expel-left";
          "Mod+Period" = "window-consume-or-expel-right";
          "Mod+1" = "workspace-switch --index 1";
          "Mod+2" = "workspace-switch --index 2";
          "Mod+3" = "workspace-switch --index 3";
          "Mod+4" = "workspace-switch --index 4";
          "Mod+5" = "workspace-switch --index 5";
          "Mod+6" = "workspace-switch --index 6";
          "Mod+7" = "workspace-switch --index 7";
          "Mod+8" = "workspace-switch --index 8";
          "Mod+9" = "workspace-switch --index 9";
          "Mod+Shift+1" = "window-move-to-workspace --index 1";
          "Mod+Shift+2" = "window-move-to-workspace --index 2";
          "Mod+Shift+3" = "window-move-to-workspace --index 3";
          "Mod+Shift+4" = "window-move-to-workspace --index 4";
          "Mod+Shift+5" = "window-move-to-workspace --index 5";
          "Mod+Shift+6" = "window-move-to-workspace --index 6";
          "Mod+Shift+7" = "window-move-to-workspace --index 7";
          "Mod+Shift+8" = "window-move-to-workspace --index 8";
          "Mod+Shift+9" = "window-move-to-workspace --index 9";
          "Mod+R" = "window-cycle-primary-extent";
          "Mod+Shift+R" = "window-cycle-secondary-extent";
          "Mod+F" = "window-toggle-maximize";
          "Mod+Shift+F" = "window-toggle-fullscreen";
          "Mod+Ctrl+F" = "window-set-primary-extent 1.0";
          "Mod+C" = "column-center";
          "Mod+Minus" = "window-modify-primary-extent -0.1";
          "Mod+Equal" = "window-modify-primary-extent +0.1";
          "Mod+Shift+Minus" = "window-modify-secondary-extent -0.1";
          "Mod+Shift+Equal" = "window-modify-secondary-extent +0.1";
          "Mod+Alt+V" = "window-toggle-floating";
          "Mod+Shift+V" = "window-focus-switch-floating";
          "Mod+W" = "column-toggle-tabbed";
          "Print" = "spawn noctalia msg screenshot-region";
          "Alt+Tab" = "spawn noctalia msg window-switcher hold";
          "Alt+Shift+Tab" = "spawn noctalia msg window-switcher hold reverse";
          "Mod+Shift+E" = "session-quit";
          "Mod+Shift+P" = "dpms-off";
        };
      };
    };
  };
}
