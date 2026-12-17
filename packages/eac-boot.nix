{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "eac-boot";
      text = ''
        read -rp "Reboot into the EAC kernel? [y/N] " answer
        [ "$answer" = "y" ] || exit 0
        sudo eac-nix-boot-next
        sudo bootctl set-oneshot eac-nix-gaming.conf
        systemctl reboot
      '';
    })
  ];
}
