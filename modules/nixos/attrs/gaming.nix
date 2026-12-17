{ pkgs, inputs, ... }:

{
  programs.steam = {
    enable = true;
    protontricks.enable = true;
    extraCompatPackages = [
      inputs.chaotic.packages.${pkgs.stdenv.hostPlatform.system}.proton-cachyos
    ];
  };

  programs.gamemode.enable = true;
  programs.gamescope.enable = true;
  hardware.xone.enable = true; # xbox wireless dongle driver
  hardware.xpadneo.enable = true; # xbox bluetooth driver
   

  # Basically I wanna keep this here without moving it to homemanager, so the tmpfile.rules is a workaround
  systemd.tmpfiles.rules = [
    "d /home/great/.config/MangoHud 0755 great users -"
    "L+ /home/great/.config/MangoHud/MangoHud.conf - - - - ${pkgs.writeText "MangoHud.conf" ''
      fps
      frame_timing
      cpu_stats
      cpu_temp
      gpu_stats
      gpu_temp
      ram
      vram
      engine_version
      gpu_name
      cpu_mhz
      vsync
      position=top-left
      toggle_hud=Shift_R+F12
      fps_limit=60,120,144,165,240
      toggle_fps_limit=Shift_L+F1
    ''}"
  ];

  environment.systemPackages = with pkgs; [
    prismlauncher
    mangohud
    protonplus
    epic-games-launcher
  ];
}
