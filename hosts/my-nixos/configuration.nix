# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, lib, inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware.nix
      ../../modules/nixos/waydroid.nix
      ../../modules/nixos/windows.nix
      ../../modules/nixos/libvirt.nix
      ../../modules/nixos/tuigreet.nix
      ../../modules/nixos/attrs/gaming.nix
      ../../modules/nixos/attrs/development.nix
      inputs.umbriel.nixosModules.default
      "${inputs.private}/comfyui.nix"
      "${inputs.private}/extra.nix"
    ];

  # Enable Flakes
  nix.settings.experimental-features = ["nix-command" "flakes"];

  # Nvidia Drivers
  hardware.graphics = {
    enable = true;
    enable32Bit = true; # needed for Steam
  };

  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {
    modesetting.enable = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    open = true;
    nvidiaSettings = true;
  };

  hardware.bluetooth.enable = true;

  # Program toggles
  programs.niri.enable = true;
  programs.umbriel.enable = true;
  programs.xwayland.enable = true; # makes X11 apps work in Wayland
  programs.nix-ld.enable = true; # runs generic binaries on the host (EAC setup)

  # Screen share portal for Wayland
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
    ];
  };
  programs.zsh.enable = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    pkgs.home-manager
    (pkgs.symlinkJoin {
      name = "legcord";
      paths = [ pkgs.legcord ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        rm $out/bin/legcord
        makeWrapper ${pkgs.legcord}/bin/legcord $out/bin/legcord \
          --add-flags "--enable-features=WebRTCPipeWireCapturer --ozone-platform-hint=auto"
      '';
    })
    (pkgs.symlinkJoin {
      name = "teamspeak6-client";
      paths = [ pkgs.teamspeak6-client ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        rm $out/bin/TeamSpeak
        makeWrapper ${pkgs.teamspeak6-client}/bin/TeamSpeak $out/bin/TeamSpeak \
          --add-flags "--ozone-platform=x11 --disable-features=UseChromeOSDirectVideoDecoder"
      '';
    })
    fastfetch
    proton-vpn-cli
    p7zip
    sbctl
  ];
  
  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 0;  # hold Space during boot for menu (prev generations)

  # Force DP-2 to native 1440p so tuigreet renders correctly

  # Binary caches
  nix.settings = {
    extra-substituters = [
      "https://noctalia.cachix.org"
      "https://nyx-cache.chaotic.cx"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk="
    ];
    # umbriel shares noctalia's cachix cache
    # Fall back to building locally if a substituter is unreachable
    fallback = true;
    connect-timeout = 10;
  };

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;
  networking.networkmanager.dns = "none";
  networking.nameservers = [ "1.1.1.1" "1.0.0.1" "9.9.9.9" ];

  # Skip blocking on network at boot
  systemd.services.NetworkManager-wait-online.enable = false;

  # zram compressed swap in RAM
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  # Set your time zone.
  time.timeZone = "America/Toronto";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_CA.UTF-8";

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = false;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.printing.enable = false;
  services.upower.enable = false;
  services.power-profiles-daemon.enable = false;

  # disable HDA codec power-save to fix pipewire 
  boot.extraModprobeConfig = "options snd_hda_intel power_save=0";

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.great = {
    shell = pkgs.zsh;
    isNormalUser = true;
    description = "Great";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # ;
  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

}
