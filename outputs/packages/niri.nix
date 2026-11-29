{
  inputs,
  pkgs,
  lib,
  d_noctalia,
  ...
}: let
  noctialia-exe = lib.getExe d_noctalia;

  d_niri = inputs.wrapper-modules.wrappers.niri.wrap {
    inherit pkgs;
    settings = {
      spawn-at-startup = [noctialia-exe];

      xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;

      input.keyboard.xkb.layout = "us";

      layout.gaps = 4;

      binds = {
        "Mod+N".spawn-sh = lib.getExe pkgs.ghostty;
        "Mod+Escape".close-window = _: {};
        "Mod+Space".spawn-sh = "${noctialia-exe} ipc call launcher toggle";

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

      window-rule = {
        open-maximized = true;
      };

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

        "DP-3" = {
          position = _: {
            props = {
              x = 1920 * 2;
              y = 0;
            };
          };
        };
      };
    };
  };
in
  d_niri
