{ pkgs, ... }:

{
  powerManagement.enable = true;

  # intel_pstate on this CPU (i7-7700HQ) only exposes "performance" and
  # "powersave" governors — "ondemand"/"conservative" aren't available and
  # would fail at activation. "powersave" is also intel_pstate's own default.
  powerManagement.cpuFreqGovernor = "powersave";

  services.tlp = {
    enable = true;

    settings = {
      CPU_ENERGY_PERF_POLICY_ON_AC = "balance_power";
      RUNTIME_PM_ON_AC = "auto";
      # No-op on this board: it has no /sys/firmware/acpi/platform_profile
      # interface (that ACPI extension showed up on laptops a few years
      # after this one). Left in so it takes effect automatically if this
      # config is ever reused on hardware that does support it.
      PLATFORM_PROFILE_ON_AC = "balanced";
      WIFI_PWR_ON_AC = "on";
    };

    # Exposes TLP over the same DBus interface as power-profiles-daemon,
    # so `powerprofilesctl get/set` works for remote profile switching
    # (over SSH, or from the dashboard) without running ppd itself.
    pd.enable = true;
  };

  # tlp-pd's unit only has WantedBy=graphical.target (it assumes a desktop
  # session), which never starts on this headless box, so the daemon never
  # comes up. Its DBus activation files are also hardcoded to activate
  # `power-profiles-daemon.service` rather than `tlp-pd.service`, so
  # on-demand bus activation can't find it either. Force it to run
  # continuously under multi-user.target instead, which sidesteps both
  # problems — once it's running it owns the bus names directly.
  systemd.services.tlp-pd.wantedBy = [ "multi-user.target" ];

  # tlp-pd's polkit policy only allows profile switches from a logind
  # session marked "active" (allow_active=yes, allow_inactive=no,
  # allow_any=no) — meant for a desktop session on a seat. SSH sessions on
  # a headless box have no seat, so logind never marks them active and
  # every switch is denied ("Not authorized to switch profile"). Grant the
  # action explicitly to admins instead.
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id == "org.freedesktop.UPower.PowerProfiles.switch-profile" &&
          subject.isInGroup("wheel")) {
        return polkit.Result.YES;
      }
    });
  '';

  services.upower.enable = true;

  environment.systemPackages = [
    pkgs.brightnessctl
    pkgs.power-profiles-daemon # just for the `powerprofilesctl` CLI
    pkgs.iw
  ];

  # Let a normal user (not just root) read/write backlight brightness.
  users.users.great.extraGroups = [ "video" ];
  services.udev.extraRules = ''
    SUBSYSTEM=="backlight", ACTION=="add", RUN+="${pkgs.coreutils}/bin/chmod 664 /sys/class/backlight/%k/brightness", RUN+="${pkgs.coreutils}/bin/chgrp video /sys/class/backlight/%k/brightness"
  '';

  # Lid stays closed permanently now that this runs headless as a server,
  # and the panel keeps whatever backlight level it had before the lid was
  # shut (nothing turns the display off on its own without a display
  # manager) — so pin it low rather than leave it wasting power/heat.
  systemd.services.set-backlight = {
    description = "Set display backlight to minimum";
    wantedBy = [ "multi-user.target" ];
    after = [ "systemd-udevd.service" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.brightnessctl}/bin/brightnessctl set 1%";
    };
  };

  # Running headless now — closing the lid shouldn't suspend the machine.
  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };
}
