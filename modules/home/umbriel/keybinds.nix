{
  # --- Volume ---
  "Mod+BracketRight" = "spawn wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+";
  "Mod+BracketLeft" = "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
  "Mod+Shift+BracketLeft" = "spawn wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
  "Mod+M" = "spawn mic-toggle";

  # --- Application Launchers ---
  "Mod+Return" = "spawn alacritty";
  "Mod+Space" = "spawn noctalia msg panel-toggle launcher";
  "Mod+A" = "spawn audio-switch";
  "Mod+Ctrl+Shift+W" = "spawn winboat-desktop";
  "Mod+Ctrl+Shift+E" = "spawn alacritty -e eac-boot";

  # --- Scratchpad ---
  "Mod+Grave" = "scratchpad-toggle term";
  "Mod+Shift+Grave" = { action = "window-move-to-scratchpad term"; repeat = false; };
  "Mod+Ctrl+Grave" = { action = "window-restore-from-scratchpad term"; repeat = false; };
  "Mod+Tab" = "scratchpad-focus-next term";

  # --- Security ---
  "Mod+Shift+Q" = "session-quit";
  "Mod+Shift+L" = "spawn swaylock";
  "Mod+Shift+P" = "dpms-off";

  # --- Window Management ---
  "Mod+Q" = { action = "window-close"; repeat = false; };
  "Mod+Shift+F" = { action = "window-toggle-fullscreen"; repeat = false; };
  "Mod+W" = { action = "window-toggle-floating"; repeat = false; };
  "Mod+Ctrl+W" = { action = "window-focus-switch-floating"; repeat = false; };
  "Mod+V" = { action = "column-toggle-tabbed"; repeat = false; };
  "Mod+Equal" = "window-modify-primary-extent +0.05";
  "Mod+Minus" = "window-modify-primary-extent -0.05";
  "Mod+Shift+Equal" = "window-modify-secondary-extent +0.05";
  "Mod+Shift+Minus" = "window-modify-secondary-extent -0.05";
  "Mod+Shift+S" = "spawn screenshot-area";

  # --- Focus Navigation ---
  "Mod+Left" = "window-focus-left";
  "Mod+Down" = "workspace-next";
  "Mod+Up" = "workspace-previous";
  "Mod+Right" = "window-focus-right";
  "Mod+H" = "window-focus-left";
  "Mod+J" = "window-focus-down";
  "Mod+K" = "window-focus-up";
  "Mod+L" = "window-focus-right";

  # --- Window Movement ---
  "Mod+Shift+Left" = "column-move-left";
  "Mod+Shift+Down" = "window-move-down";
  "Mod+Shift+Up" = "window-move-up";
  "Mod+Shift+Right" = "column-move-right";
  "Mod+Shift+H" = "column-move-left";
  "Mod+Shift+J" = "window-move-down";
  "Mod+Shift+K" = "window-move-up";

  # --- Monitor Navigation ---
  "Mod+Ctrl+Left" = "output-focus-left";
  "Mod+Ctrl+Right" = "output-focus-right";
  "Mod+Ctrl+H" = "output-focus-left";
  "Mod+Ctrl+L" = "output-focus-right";

  # --- Move to Monitor ---
  "Mod+Shift+Ctrl+Left" = "column-move-to-output-left";
  "Mod+Shift+Ctrl+Right" = "column-move-to-output-right";
  "Mod+Shift+Ctrl+H" = "column-move-to-output-left";
  "Mod+Shift+Ctrl+L" = "column-move-to-output-right";

  # --- Workspace Focus ---
  "Mod+Ctrl+Down" = "workspace-next";
  "Mod+Ctrl+Up" = "workspace-previous";
  "Mod+Ctrl+J" = "workspace-next";
  "Mod+Ctrl+K" = "workspace-previous";

  # --- Move Window to Workspace ---
  "Mod+Shift+Ctrl+Down" = "column-move-to-workspace-next";
  "Mod+Shift+Ctrl+Up" = "column-move-to-workspace-previous";
  "Mod+Shift+Ctrl+J" = "column-move-to-workspace-next";
  "Mod+Shift+Ctrl+K" = "column-move-to-workspace-previous";

  # --- Mouse Wheel Navigation ---
  "Mod+WheelDown" = "workspace-next";
  "Mod+WheelUp" = "workspace-previous";
  "Mod+Ctrl+WheelDown" = "column-move-to-workspace-next";
  "Mod+Ctrl+WheelUp" = "column-move-to-workspace-previous";

  # --- Numbered Workspaces ---
  "Mod+1" = "workspace-switch 1";
  "Mod+2" = "workspace-switch 2";
  "Mod+3" = "workspace-switch 3";
  "Mod+4" = "workspace-switch 4";
  "Mod+5" = "workspace-switch 5";
  "Mod+6" = "workspace-switch 6";
  "Mod+7" = "workspace-switch 7";
  "Mod+8" = "workspace-switch 8";
  "Mod+9" = "workspace-switch 9";

  # --- Move to Numbered Workspace ---
  "Mod+Ctrl+1" = "column-move-to-workspace 1";
  "Mod+Ctrl+2" = "column-move-to-workspace 2";
  "Mod+Ctrl+3" = "column-move-to-workspace 3";
  "Mod+Ctrl+4" = "column-move-to-workspace 4";
  "Mod+Ctrl+5" = "column-move-to-workspace 5";
  "Mod+Ctrl+6" = "column-move-to-workspace 6";
  "Mod+Ctrl+7" = "column-move-to-workspace 7";
  "Mod+Ctrl+8" = "column-move-to-workspace 8";
  "Mod+Ctrl+9" = "column-move-to-workspace 9";
}
