{ host, config, pkgs, lib, ... }:

let
  keybinds = import ./keybinds.nix;
  windowrules = import ./windowrules.nix;
  monitors = import ./monitors.nix;
in
{
  home.packages = with pkgs; [
    niri
    xwayland-satellite
    awww
    swayidle
    (writeShellApplication {
      name = "mic-toggle";
      runtimeInputs = with pkgs; [ wireplumber pipewire gnugrep coreutils ];
      text = ''
        id=$(wpctl status | grep 'Mic1__source ' | grep -oE '[0-9]+' | head -1 || true)
        if [ -z "$id" ]; then exit 1; fi
        wpctl set-mute "$id" toggle
        if wpctl get-volume "$id" | grep -q MUTED; then
          pw-play /run/current-system/sw/share/sounds/freedesktop/stereo/dialog-error.oga &
        else
          pw-play /run/current-system/sw/share/sounds/freedesktop/stereo/message.oga &
        fi
      '';
    })
  ] ++ lib.optional (!config.programs.noctalia.enable) pkgs.waybar;

  xdg.configFile."niri/config.kdl" = {
    text = ''
        prefer-no-csd // client side decorations
        screenshot-path "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png"

        // Layout Defaults
        layout {
            gaps 5
            center-focused-column "never"

            preset-column-widths {
                proportion 0.33333
                proportion 0.5
                proportion 0.66667
            }
            default-column-width { proportion 0.5; }

            focus-ring {
                active-color "#e0e0e0"
                inactive-color "#3d3d3d"
            }
        }

        // Graphical compatability
        environment {
            XDG_CURRENT_DESKTOP "niri"
            GTK_USE_PORTAL "1"
            MOZ_ENABLE_WAYLAND "1"
            QT_QPA_PLATFORM "wayland"
            ELECTRON_OZONE_PLATFORM_HINT "wayland"
            QT_QPA_PLATFORMTHEME "gtk3"
            QT_QPA_PLATFORMTHEME_QT6 "gtk3"
            TERMINAL "alacritty"

            // NVIDIA Gaming Optimizations
            __GL_GSYNC_ALLOWED "1"
            __GL_VRR_ALLOWED "1"
            PROTON_ENABLE_NVAPI "1"
            PROTON_HIDE_NVIDIA_GPU "0"
            PROTON_ENABLE_NGX_UPDATER "1"
        }

        hotkey-overlay {
            skip-at-startup
        }

        // Imported Monitor Configuration
        ${monitors}

        // Wallpaper
        ${lib.optionalString (!config.programs.noctalia.enable) ''
        spawn-at-startup "${pkgs.awww}/bin/awww-daemon"
        spawn-at-startup "sh" "-c" "sleep 1 && ${pkgs.awww}/bin/awww img ${../../../wallpapers/nix.png}"
        ''}

        // Imported Window Rules
        ${windowrules}

        // Imported Keybinds
        ${keybinds}
    '';
    force = true;
  };

  # Niri boot checkpoint
  systemd.user.targets.niri-session = {
    Unit = {
      Description = "Niri compositor session";
      Documentation = "man:systemd.special(7)";
      BindsTo = "graphical-session.target";
      Wants = "graphical-session-pre.target";
      After = "graphical-session-pre.target";
    };
  };	


  # Xwayland service for X11 app compatability
  systemd.user.services.xwayland-satellite = {
    Unit = {
      Description = "Xwayland outside Wayland";
      BindsTo = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      Type = "notify";
      NotifyAccess = "all";
      ExecStart = "${pkgs.xwayland-satellite}/bin/xwayland-satellite";
      StandardOutput = "journal";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };

  # Polkit authentication agent
  systemd.user.services.polkit-gnome = {
    Unit = {
      Description = "Polkit authentication agent";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };

  # Screen sleep after 10 min idle
  systemd.user.services.swayidle = {
    Unit = {
      Description = "Idle manager for niri";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = ''${pkgs.swayidle}/bin/swayidle -w timeout 600 "${pkgs.niri}/bin/niri msg action power-off-monitors" resume "${pkgs.niri}/bin/niri msg action power-on-monitors"'';
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };

  # Waybar service
  systemd.user.services.waybar = lib.mkIf (!config.programs.noctalia.enable) {
    Unit = {
      Description = "Waybar status bar";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
      ConditionEnvironment = "XDG_CURRENT_DESKTOP=niri";
    };
    Service = {
      ExecStart = "${pkgs.waybar}/bin/waybar";
      Restart = "on-failure";
      RestartSec = "1s";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
