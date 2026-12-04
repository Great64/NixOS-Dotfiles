{ ... }:

let
  keybinds = import ./keybinds.nix;
  windowRules = import ./windowrules.nix;
  outputs = import ./monitors.nix;
in
{
  programs.umbriel = {
    enable = true;
    settings = {
      layout = {
        gap = 5;
        extent_presets = [ 0.33333 0.5 0.66667 ];
        scrolling.default_extent_fraction = 0.5;
      };

      colors.border = {
        focused = "#e0e0e0ff";
        unfocused = "#3d3d3dff";
      };

      input.keyboard.numlock_toggle = true;

      output = outputs;
      keybinds = keybinds;
      window_rule = windowRules;
    };
  };
}
