{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "screenshot-area";
      runtimeInputs = with pkgs; [ grim slurp satty wl-clipboard ];
      text = ''
        grim -g "$(slurp)" - | satty -f - --early-exit --copy-command wl-copy \
          --output-filename "$HOME/Pictures/Screenshots/satty-$(date +%Y%m%d-%H%M%S).png"
      '';
    })
  ];
}
