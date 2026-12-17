{ inputs, pkgs, ... }:

let
  umbrielPkg = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default;

  idleOff = pkgs.writeShellScript "idle-dpms-off" ''
    ${pkgs.procps}/bin/pgrep -f "reaper SteamLaunch" > /dev/null && exit 0
    if [ "$XDG_CURRENT_DESKTOP" = "niri" ]; then
      ${pkgs.niri}/bin/niri msg action power-off-monitors
    else
      ${umbrielPkg}/bin/umbriel msg dpms-off
    fi
  '';

  idleOn = pkgs.writeShellScript "idle-dpms-on" ''
    if [ "$XDG_CURRENT_DESKTOP" = "niri" ]; then
      ${pkgs.niri}/bin/niri msg action power-on-monitors
    else
      ${umbrielPkg}/bin/umbriel msg dpms-on
    fi
  '';
in
{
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
      Description = "Idle manager";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.swayidle}/bin/swayidle -w timeout 600 ${idleOff} resume ${idleOn}";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
