{ pkgs, lib, inputs, ... }:

{
  imports = [ inputs.waydroid-nvidia-nix.nixosModules.waydroid-nvidia ];

  virtualisation.waydroid.enable = true;

  # GPU-accelerated waydroid on the NVIDIA GPU (nvidia-prolapse mode, Android 13 only)
  # after rebuild: `sudo waydroid-nvidia-setup`, then re-run after any nvidia driver update
  # package must match services.waydroid-nvidia.package exactly, or the container
  # service's ExecStart conflicts between the two modules
  virtualisation.waydroid.package = inputs.waydroid-nvidia-nix.packages.x86_64-linux.waydroid-nvidia-full;
  services.waydroid-nvidia.enable = true;
  services.waydroid-nvidia.package = inputs.waydroid-nvidia-nix.packages.x86_64-linux.waydroid-nvidia-full;

  # Venus server only for the main user, not the greeter session
  systemd.user.services.wd-venus.unitConfig.ConditionUser = "great";

  # Don't start container at boot; run `systemctl start waydroid-container` on demand
  systemd.services.waydroid-container.wantedBy = lib.mkForce [];

  environment.systemPackages = with pkgs; [
    wl-clipboard
    waydroid-helper
  ];
}
