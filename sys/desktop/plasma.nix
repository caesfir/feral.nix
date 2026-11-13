{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

### KDE plasma

{

  services = {
    desktopManager = {
      plasma6 = {
        enable = true; # Core Plasma Desktop Environment.
        enableQt5Integration = false;
      };
    };
  };

  programs = {
    kde-pim = {
      enable = false; # Removes bloat KDE packages bundled with Plasma.
    };
  };

  environment = {
    plasma6 = {
      excludePackages = with pkgs; [ # Removes bloat KDE packages bundled with Plasma.
        orca
        ] ++ (with kdePackages; [
      # Oxygen Theme
        oxygen
        oxygen-icons
        oxygen-sounds
      # Wallet
        kwallet
        kwallet-pam
        kwalletmanager
      # Core
        kio-extras
        knighttime
        drkonqi
        kdeplasma-addons
        kinfocenter
        plasma-workspace-wallpapers # Wallpaper
        elisa
        okular
        khelpcenter
        krdp
        qtsensors
        baloo
        milou
        baloo-widgets
        plasma5support # Plasma 5
      # On-Screen Keyboard
        plasma-keyboard
        qtvirtualkeyboard
        print-manager
        skanpage
        plasma-thunderbolt
        kdenetwork-filesharing
      ]);
    };
  };

}
