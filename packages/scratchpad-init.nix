{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "scratchpad-init";
      runtimeInputs = [ pkgs.coreutils ];
      text = ''
        # start one window at a time so the layout order is fixed
        launch() {
          name=$1
          shift
          alacritty --class "scratchpad-$name" "$@" &
          for _ in $(seq 50); do
            [[ $(umbriel windows) == *"scratchpad-$name"* ]] && break
            sleep 0.05
          done
          sleep 0.1
        }
        # focus a scratchpad window by name
        focus() {
          for _ in $(seq 12); do
            [[ $(umbriel focused-window) == *"scratchpad-$1"* ]] && return
            umbriel msg window-focus-next
            sleep 0.05
          done
        }
        launch term
        launch files -e yazi
        umbriel msg scratchpad-toggle term
        sleep 0.1
        focus files
        launch notes -e nvim "$HOME/notes.md"
        focus files
        launch btop -e btop
        umbriel msg scratchpad-toggle term
      '';
    })
  ];
}
