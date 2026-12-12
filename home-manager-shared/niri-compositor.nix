{ lib, osConfig, ... }: {
  config = {
    wayland.windowManager.niri = lib.mkIf osConfig.programs.niri.enable {
      enable = true;

      extraConfig = ''
        // Include all the Niri settings controlled by the Dux Shell (f.k.a DankMaterialShell)
        include "~/.config/niri/dms/outputs.kdl" optional=true
        include "~/.config/niri/dms/colors.kdl" optional=true
        include "~/.config/niri/dms/layout.kdl" optional=true
        include "~/.config/niri/dms/alttab.kdl" optional=true
        include "~/.config/niri/dms/wpblur.kdl" optional=true
        include "~/.config/niri/dms/binds.kdl" optional=true
        include "~/.config/niri/dms/cursor.kdl" optional=true
        include "~/.config/niri/dms/windowrules.kdl" optional=true

        // Launch Dux Shell when Niri starts up
        spawn-at-startup "dms" "run"

        // Launch Dux Calendar when Niri starts up
        spawn-at-startup "dcal" "run" "--session" "--hidden"

        // Re-import session env vars as sometimes Niri fails to do it during startup.
        spawn-sh-at-startup "for i in $(seq 1 30); do systemctl --user import-environment WAYLAND_DISPLAY DISPLAY XDG_CURRENT_DESKTOP NIRI_SOCKET 2>/dev/null && dbus-update-activation-environment --systemd WAYLAND_DISPLAY DISPLAY XDG_CURRENT_DESKTOP NIRI_SOCKET 2>/dev/null && break; sleep 0.5; done"
      '';

      settings = {
        # Don't show the "Important Hotkeys" pop-up on login.
        hotkey-overlay.skip-at-startup = { };

        # Enable tap inputs on touchpads
        input.touchpad = {
          tap = { };
          tap-button-map = "left-right-middle";
        };

        # Remap Caps Lock to Escape
        input.keyboard.xkb.options = "caps:escape";

        # Enable switching to previous workspace by trying to switch to the current one
        input.workspace-auto-back-and-forth = { };

        binds = {
          "Mod+Shift+Slash".show-hotkey-overlay = { };

          "Mod+r" = {
            _props.hotkey-overlay-title = "Open the App Launcher";
            spawn = [
              "dms"
              "ipc"
              "call"
              "spotlight"
              "toggle"
            ];
          };

          "Mod+t" = {
            _props.hotkey-overlay-title = "Open the default Terminal";
            spawn = "xdg-terminal-exec";
          };

          "Mod+b" = {
            _props.hotkey-overlay-title = "Open the default Browser";
            spawn = [
              "xdg-open"
              "http://"
            ];
          };

          "Mod+p" = {
            _props.hotkey-overlay-title = "Toggle the built-in Display";
            spawn-sh = "niri msg -j outputs | jq -e '.[\"eDP-1\"].logical == null' >/dev/null && niri msg output eDP-1 on || niri msg output eDP-1 off";
          };

          "Mod+q".close-window = { };

          "Mod+w".toggle-overview = { };

          "Mod+s" = {
            _props.hotkey-overlay-title = "Open the Dux Shell Overview";
            spawn = [
              "dms"
              "ipc"
              "call"
              "dash"
              "toggle"
              "overview"
            ];
          };

          "Mod+n" = {
            _props.hotkey-overlay-title = "Open Notifications";
            spawn = [
              "dms"
              "ipc"
              "call"
              "widget"
              "toggle"
              "notificationButton"
            ];
          };

          "Mod+v" = {
            _props.hotkey-overlay-title = "Open Clipboard";
            spawn = [
              "dms"
              "ipc"
              "call"
              "clipboard"
              "toggle"
            ];
          };

          "Mod+m".maximize-window-to-edges = { };
          "Mod+f".maximize-column = { };
          "Mod+Ctrl+f".expand-column-to-available-width = { };
          "Mod+Shift+f".fullscreen-window = { };

          "Mod+a".consume-or-expel-window-left = { };
          "Mod+e".consume-or-expel-window-right = { };
          "Mod+y".toggle-column-tabbed-display = { };
          "Mod+g".toggle-window-floating = { };
          "Mod+Shift+g".switch-focus-between-floating-and-tiling = { };

          "Mod+h".focus-column-left = { };
          "Mod+j".focus-window-down = { };
          "Mod+k".focus-window-up = { };
          "Mod+l".focus-column-right = { };

          "Mod+Left".focus-column-left = { };
          "Mod+Down".focus-window-down = { };
          "Mod+Up".focus-window-up = { };
          "Mod+Right".focus-column-right = { };

          "Mod+Ctrl+h".move-column-left = { };
          "Mod+Ctrl+j".move-window-down = { };
          "Mod+Ctrl+k".move-window-up = { };
          "Mod+Ctrl+l".move-column-right = { };

          "Mod+Ctrl+Left".move-column-left = { };
          "Mod+Ctrl+Down".move-window-down = { };
          "Mod+Ctrl+Up".move-window-up = { };
          "Mod+Ctrl+Right".move-column-right = { };

          "Mod+Shift+h".set-column-width = "-10%";
          "Mod+Shift+j".set-window-height = "-10%";
          "Mod+Shift+k".set-window-height = "+10%";
          "Mod+Shift+l".set-column-width = "+10%";

          "Mod+Shift+Left".set-column-width = "-10%";
          "Mod+Shift+Down".set-window-height = "-10%";
          "Mod+Shift+Up".set-window-height = "+10%";
          "Mod+Shift+Right".set-column-width = "+10%";

          "Mod+i".focus-workspace-up = { };
          "Mod+o".focus-workspace-down = { };
          "Mod+Page_Up".focus-workspace-up = { };
          "Mod+Page_Down".focus-workspace-down = { };
          "Mod+1".focus-workspace = 1;
          "Mod+2".focus-workspace = 2;
          "Mod+3".focus-workspace = 3;
          "Mod+4".focus-workspace = 4;
          "Mod+5".focus-workspace = 5;
          "Mod+6".focus-workspace = 6;
          "Mod+7".focus-workspace = 7;
          "Mod+8".focus-workspace = 8;
          "Mod+9".focus-workspace = 9;

          "Mod+Ctrl+i".move-column-to-workspace-up = { };
          "Mod+Ctrl+o".move-column-to-workspace-down = { };
          "Mod+Ctrl+Page_Up".move-column-to-workspace-up = { };
          "Mod+Ctrl+Page_Down".move-column-to-workspace-down = { };
          "Mod+Ctrl+1".move-column-to-workspace = 1;
          "Mod+Ctrl+2".move-column-to-workspace = 2;
          "Mod+Ctrl+3".move-column-to-workspace = 3;
          "Mod+Ctrl+4".move-column-to-workspace = 4;
          "Mod+Ctrl+5".move-column-to-workspace = 5;
          "Mod+Ctrl+6".move-column-to-workspace = 6;
          "Mod+Ctrl+7".move-column-to-workspace = 7;
          "Mod+Ctrl+8".move-column-to-workspace = 8;
          "Mod+Ctrl+9".move-column-to-workspace = 9;

          "Print".screenshot = {
            _props.show-pointer = false;
          };
          "Shift+Print".screenshot-window = {
            _props.show-pointer = false;
          };

          "Mod+Escape" = {
            _props.hotkey-overlay-title = "Lock the Screen";
            spawn = [
              "dms"
              "ipc"
              "call"
              "lock"
              "lock"
            ];
          };

          "Mod+x" = {
            _props.hotkey-overlay-title = "Open the Power Menu";
            spawn = [
              "dms"
              "ipc"
              "call"
              "powermenu"
              "toggle"
            ];
          };

          "XF86AudioRaiseVolume" = {
            _props.allow-when-locked = true;
            spawn = [
              "dms"
              "ipc"
              "call"
              "audio"
              "increment"
              "5"
            ];
          };
          "XF86AudioLowerVolume" = {
            _props.allow-when-locked = true;
            spawn = [
              "dms"
              "ipc"
              "call"
              "audio"
              "decrement"
              "5"
            ];
          };
          "XF86AudioMute" = {
            _props.allow-when-locked = true;
            spawn = [
              "dms"
              "ipc"
              "call"
              "audio"
              "mute"
            ];
          };
          "XF86AudioMicMute" = {
            _props.allow-when-locked = true;
            spawn = [
              "dms"
              "ipc"
              "call"
              "mic"
              "mute"
            ];
          };
          "XF86MonBrightnessUp" = {
            _props.allow-when-locked = true;
            spawn = [
              "dms"
              "ipc"
              "call"
              "brightness"
              "increment"
              "5"
              "backlight:amdgpu_bl1"
            ];
          };
          "XF86MonBrightnessDown" = {
            _props.allow-when-locked = true;
            spawn = [
              "dms"
              "ipc"
              "call"
              "brightness"
              "decrement"
              "5"
              "backlight:amdgpu_bl1"
            ];
          };
          "XF86AudioPlay" = {
            _props.allow-when-locked = true;
            spawn = [
              "dms"
              "ipc"
              "call"
              "mpris"
              "playPause"
            ];
          };
          "XF86AudioNext" = {
            _props.allow-when-locked = true;
            spawn = [
              "dms"
              "ipc"
              "call"
              "mpris"
              "next"
            ];
          };
          "XF86AudioPrev" = {
            _props.allow-when-locked = true;
            spawn = [
              "dms"
              "ipc"
              "call"
              "mpris"
              "previous"
            ];
          };
          "XF86AudioStop" = {
            _props.allow-when-locked = true;
            spawn = [
              "dms"
              "ipc"
              "call"
              "mpris"
              "stop"
            ];
          };
        };
      };
    };
  };
}
