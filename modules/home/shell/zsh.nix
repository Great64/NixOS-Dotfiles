{ config, pkgs, ... }: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ll = "lsd -l";
      v = "nvim";
      lazyvim = "PATH=${pkgs.tree-sitter}/bin:\$PATH NVIM_APPNAME=nvim-lazyvim ${pkgs.neovim-unwrapped}/bin/nvim";
      lg = "lazygit";
      edit = "sudo -e";
      update = "cd ~/my-nixos && sudo nixos-rebuild switch --flake .#my-nixos --impure --no-reexec";
      update-lock = "cd ~/my-nixos && nix flake update";
      nsh = "nix-shell -p";
      vpnc = "protonvpn connect";
      vpnd = "protonvpn disconnect";
      tor = "npx torlnk";
    };

    history = {
      size = 10000;
      path = "${config.xdg.dataHome}/zsh/history";
      ignoreAllDups = true;
      ignorePatterns = ["rm *" "pkill *" "cp *"];
    };
    
    # Custom p7zip alias
    initContent = ''
      unz() { 7z x "$1" -o"''${1%.*}"; }

      waydroid() {
        if [[ $# -eq 0 ]]; then
          sudo systemctl start waydroid-container || return
          command waydroid status 2>/dev/null | grep -q "Session:.*RUNNING" || { command waydroid session start & disown; }
          until command waydroid status 2>/dev/null | grep -q "Session:.*RUNNING"; do sleep 1; done
          command waydroid show-full-ui
        else
          command waydroid "$@"
        fi
      }
    '';
  };
}
