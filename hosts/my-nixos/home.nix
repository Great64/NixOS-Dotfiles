{ inputs, lib, config, pkgs, ... }:

{
  home = {
    username = "great";
    homeDirectory = "/home/great";
  };

  imports = [
    inputs.umbriel.homeModules.default
    ../../modules/home/session.nix
    ../../modules/home/niri/niri.nix
    ../../modules/home/umbriel/umbriel.nix
    ../../modules/home/shell/kitty
    ../../modules/home/shell/alacritty
    ../../modules/home/shell/tmux.nix
    ../../modules/home/shell/zsh.nix
    ../../modules/home/shell/starship.nix
    ../../modules/home/browsers.nix
    ../../modules/home/shell/rofi.nix
    ../../modules/home/shell/editors
    ../../packages/audio-switch.nix
    ../../packages/eac-boot.nix
    ../../packages/mic-toggle.nix
    ../../packages/scratchpad-init.nix
    ../../packages/screenshot-area.nix
    ../../modules/home/shell/swaylock.nix
    ../../modules/home/shell/noctalia.nix
    ../../modules/home/shell/yazi.nix
    ../../modules/home/shell/lsd
    "${inputs.private}/overrides.nix"
  ];

  nixpkgs.config.allowUnfree = true;
  nixpkgs.overlays = [ inputs.torlink.overlays.default ];
  
  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    # # Adds the 'hello' command to your environment. It prints a friendly
    # # "Hello, world!" when run.
    # pkgs.hello

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
    nerd-fonts.fira-code
    btop
    claude-code
    uv      # nixOS friendly python/pip
    python3 # system python for uv (UV_PYTHON_DOWNLOADS=never)
    rustup
    gcc     # C linker for cargo builds (e.g. rtk)
    nodejs  # required by caveman installer (needs node >=18)
    lazygit
    obsidian
    spotify
    torlink
    vlc
    mpv
    satty
    grim
    slurp
    wl-clipboard
    prismlauncher
    libreoffice
    audacity
    obs-studio
    pavucontrol
  ];

  home.sessionPath = [ "$HOME/.local/bin" ];  # uv tool installs land here

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # ''
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/great/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  services.easyeffects.enable = true;

  home.pointerCursor = {
    enable = true;
    package = pkgs.kdePackages.breeze;
    name = "breeze_cursors";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "Philip";
      email = "philipozog@gmail.com";
    };
  };

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "25.11"; # Please read the comment before changing.
}
