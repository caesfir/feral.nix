{
  description = "feral.nix";

  inputs = {
### Core
   # NixPKGs UnStable
    nixpkgs = {
      url = "github:nixos/nixpkgs?ref=nixos-unstable";
    };
   # NixPKGs UnStable Small
    nixpkgs-small = {
      url = "github:nixos/nixpkgs?ref=nixos-unstable-small";
    };
   # Home Manager
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
   # NUR
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
   # Chaotic Nyx
    chaotic = {
      url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
    };
#    # Lix
#     lix = {
#       url = "https://git.lix.systems/lix-project/lix/archive/main.tar.gz";
#       flake = false;
#     };
#    # Lix Module
#     lix-module = {
#       url = "https://git.lix.systems/lix-project/nixos-module/archive/main.tar.gz";
#       inputs.nixpkgs.follows = "nixpkgs";
#       inputs.lix.follows = "lix";
#     };
### Configs
#    # Nix Software Center
#     nix-software-center = {
#       url = "github:snowfallorg/nix-software-center";
#       inputs.nixpkgs.follows = "nixpkgs";
#     };
#    # NixOS Conf Editor
#     nixos-conf-editor = {
#       url = "github:snowfallorg/nixos-conf-editor";
#       inputs.nixpkgs.follows = "nixpkgs";
#     };
### Apps
   # FireFox Nightly
    firefox-nightly = {
      url = "github:nix-community/flake-firefox-nightly";
      inputs.nixpkgs.follows = "nixpkgs";
    };
#    # Steam Millennium
#     millennium = {
#       url = "github:SteamClientHomebrew/Millennium/next?dir=packages/nix";
#       inputs.nixpkgs.follows = "nixpkgs";
#     };
### WM
   # Hyprland
    hyprland = {
      url = "github:hyprwm/Hyprland";
    };
#    # Quickshell
#     quickshell = {
#       url = "git+https://git.outfoxxed.me/quickshell/quickshell";
#       inputs.nixpkgs.follows = "nixpkgs";
#     };
#    # Caelestia
#     caelestia = {
#       url = "github:caelestia-dots/shell";
#       inputs.nixpkgs.follows = "nixpkgs";
#     };
### Tools
#    # Plasma Manager
#     plasma-manager = {
#       url = "github:nix-community/plasma-manager";
#       inputs.nixpkgs.follows = "nixpkgs";
#       inputs.home-manager.follows = "home-manager";
#     };
   # Nix Index Database
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
#    # Stylix
#     stylix = {
#       url = "github:nix-community/stylix";
#       inputs.nixpkgs.follows = "nixpkgs";
#     };
#    # Helix
#     helix = {
#       url = "github:helix-editor/helix";
#       inputs.nixpkgs.follows = "nixpkgs";
#     };
### Noctalia
   # Noctalia
    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
    };
   # Noctalia Greeter
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter/cachix";
    };
   # Noctalia Plugins
    noctalia-plugins = {
      url = "github:noctalia-dev/official-plugins";
      flake = false;
    };
   # Umbriel
    umbriel = {
      url = "github:noctalia-dev/umbriel/cachix";
    };
#    # Umbriel Portal
#     xdg-desktop-portal-umbriel = {
#       url = "github:noctalia-dev/xdg-desktop-portal-umbriel/cachix";
#     };
   # Luciole
    luciole = {
      url = "github:noctalia-dev/luciole/cachix";
    };
### Third Party
#   ## Nix Alien
#     nix-alien = {
#       url = "github:thiagokokada/nix-alien";
#     };
#   ## Spicetify
#     spicetify = {
#       url = "github:Gerg-L/spicetify-nix";
#       inputs.nixpkgs.follows = "nixpkgs";
#     };

  };

  outputs = inputs@{
    self,
    nixpkgs,
    ...
  }: {
    # Nix
    nixosConfigurations = {
      ZIN = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs self;
          username = "Feral";
          hostname = "ZIN";
          system = "x86_64-linux";
          timezone = "Asia/Kolkata";
          storage = {
            uuid = {
              root = "/dev/disk/by-uuid/33333333-7469-7469-7469-333333333333"; # UUID of Root | /
              boot = "/dev/disk/by-uuid/5555-7469";                            # UUID of Boot | /boot
              home = "/ZIN/Linux/Home/Nix";                                    # UUID of Home | /home
            };
            fs = {
              root = "btrfs"; # File System of Root | /
              boot = "vfat";  # File System of Boot | /boot
              home = "none";  # File System of Home | /home
            };
          };
        };
        modules = [
          ./cre/bob.nix
          ./cre/sys.nix
          ./cre/usr.nix
        ];
      };
    };
  };

}
