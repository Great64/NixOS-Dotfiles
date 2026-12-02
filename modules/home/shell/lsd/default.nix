{ pkgs, ... }:

{
  home.packages = [ pkgs.lsd ];

  xdg.configFile."lsd/config.yaml".source = ../../../../artifacts/lsd/config.yaml;
}
