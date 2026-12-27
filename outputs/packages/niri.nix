{
  pkgs,
  lib,
  wrapper-modules,
  d_noctalia,
}: let
  noctialia-exe = lib.getExe d_noctalia;

  d_niri = wrapper-modules.wrappers.niri.wrap {
    inherit pkgs;
    settings = {
      spawn-at-startup = [noctialia-exe];

      xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;

      input.keyboard.xkb.layout = "us";

      layout.gaps = 4;

      binds = {
        "Mod+N".spawn-sh = lib.getExe pkgs.ghostty;
        "Mod+Escape".close-window = _: {};
        "Mod+Space".spawn-sh = "${noctialia-exe} msg panel-toggle launcher";

        "Mod+1".toggle-overview = {};

        "Mod+H".focus-column-left = {};
        "Mod+L".focus-column-right = {};
        "Mod+J".focus-workspace-down = {};
        "Mod+K".focus-workspace-up = {};

        "Mod+Ctrl+H".focus-monitor-left = {};
        "Mod+Ctrl+L".focus-monitor-right = {};
        "Mod+Ctrl+J".focus-workspace-down = {};
        "Mod+Ctrl+K".focus-workspace-up = {};

        "Mod+Alt+H".move-column-left-or-to-monitor-left = {};
        "Mod+Alt+L".move-column-right-or-to-monitor-right = {};
        "Mod+Alt+J".move-window-down-or-to-workspace-down = {};
        "Mod+Alt+K".move-window-up-or-to-workspace-up = {};
      };

      window-rules = [
        {
          open-maximized = true;
        }
        {
          matches = [
            {
              app-id = "firefox";
              title = "^Picture-in-Picture$";
            }
          ];

          open-floating = true;
          open-maximized = false;
          default-column-width = {fixed = 512;};
          default-window-height = {fixed = 256;};
        }
        {
          matches = [
            {
              app-id = "steam_app_292030";
            }
          ];

          open-on-output = "HDMI-A-1";
        }
      ];

      outputs = {
        "DP-1" = {
          position = _: {
            props = {
              x = 0;
              y = 0;
            };
          };
        };

        "DP-2" = {
          position = _: {
            props = {
              x = 1920;
              y = 0;
            };
          };
        };

        "HDMI-A-1" = {
          position = _: {
            props = {
              x = 1920 * 2;
              y = 0;
            };
          };

          mode = "3840x2160@120.000";
        };
      };
    };
  };
in
  d_niri
