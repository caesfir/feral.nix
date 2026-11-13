{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

### GNOME

{

  programs = {
    gnome-disks.enable = false;
    gnome-terminal.enable = false;
  };


  services = {
    desktopManager = {
      gnome = {
        enable = true; # Core GNOME Desktop Environment.
        sessionPath = with pkgs; [
          gnome-tweaks
          gnome-menus
          nautilus
        ];
      };
    };
    gnome = {
      at-spi2-core.enable = lib.mkForce false;
      core-apps.enable = false;
      core-developer-tools.enable = false;

      core-os-services.enable = true;
      core-shell.enable = true;

      evolution-data-server.enable = lib.mkForce false;
      games.enable = false;
      gcr-ssh-agent.enable = false;
      glib-networking.enable = true;
      gnome-browser-connector.enable = true;
      gnome-initial-setup.enable = false;
      gnome-keyring.enable = true;
      gnome-online-accounts.enable = false;
      gnome-remote-desktop.enable = false;
      gnome-settings-daemon.enable = true;
      gnome-software.enable = true;
      gnome-user-share.enable = false;
      localsearch.enable = true;
      rygel.enable = false;
      sushi.enable = false;
      tinysparql.enable = true;
    };
  };

  environment = {
    gnome = {
      excludePackages = with pkgs; [ # Removes bloat packages bundled with GNOME.
        orca
        gnome-backgrounds
        gnome-tour
        gnome-user-docs
        gnome-tecla
        baobab
        decibels
        epiphany
        gnome-calculator
        gnome-calendar
        gnome-characters
        gnome-clocks
        gnome-connections
        gnome-console
        gnome-contacts
        gnome-font-viewer
        gnome-logs
        gnome-maps
        gnome-music
        gnome-system-monitor
        gnome-text-editor
        gnome-weather
        loupe
        papers
        showtime
        simple-scan
        snapshot
        yelp
      ];
    };
  };

}
