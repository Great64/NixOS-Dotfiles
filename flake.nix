{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable"; # unstable required for Noctalia

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    torlink.url = "github:baairon/torlink";

    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    eac-nix = {
      url = "github:d1shburn/eac-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia.url = "github:noctalia-dev/noctalia/cachix";

    umbriel = {
      url = "github:noctalia-dev/umbriel/cachix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    chaotic = {
      url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    waydroid-nvidia-nix = {
      url = "github:yigexuanmu/waydroid-nvidia-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    private = {
      url = "path:/home/great/.config/nixos-local";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, home-manager, ... } @ inputs:
  let
    # shared by the ordinary and EAC outputs
    hostModules = [
      ./hosts/my-nixos/configuration.nix
      home-manager.nixosModules.home-manager
      {
        home-manager.useUserPackages = true;
        home-manager.users.great.imports = [ ./hosts/my-nixos/home.nix ];
        home-manager.extraSpecialArgs = { inherit inputs; };
      }
    ];
  in {
    nixosConfigurations.my-nixos = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = hostModules ++ [
        inputs.lanzaboote.nixosModules.lanzaboote
        inputs.eac-nix.nixosModules.update
        ({ lib, ... }: {
          boot.loader.systemd-boot.enable = lib.mkForce false; # replaced by lanzaboote
          boot.lanzaboote = {
            enable = true;
            pkiBundle = "/var/lib/sbctl";
          };
          programs.eac-nix.update = {
            enable = true;
            flake = self.outPath;
            configuration = "nixos-eac";
          };
        })
      ];
    };

    # CachyOS-signed kernel boot entry for EAC games
    nixosConfigurations.nixos-eac = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = hostModules ++ [
        inputs.eac-nix.nixosModules.default
        {
          programs.eac-nix = {
            enable = true;
            nvidia.enable = true;
          };
          hardware.graphics.enable32Bit = true;
          nixpkgs.config.nvidia.acceptLicense = true;
        }
      ];
    };

    nixosConfigurations.excalibur = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/excalibur/configuration.nix
      ];
    };
  };
}
