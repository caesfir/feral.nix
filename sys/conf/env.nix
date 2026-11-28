{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

{

### APPSTREAM
  appstream = {
    enable = true;
  };

### PROGRAMS
  programs = {
    appimage = {
      enable = true; # AppImage integration.
      binfmt = true; # appimage-run integration.
    };
  };

### HARDWARE
  hardware = {
    enableRedistributableFirmware = true;
    firmwareCompression = "zstd";
    bluetooth = {
      enable = true; # Bluetooth
    };
  };

### SERVICES
  services = {
    flatpak = {
      enable = true; # Flatpak integration.
    };
    envfs = {
      enable = true;
    };
    fwupd = {
      enable = true;
      extraRemotes = [ "lvfs" "lvfs-testing" "lvfs-embargo" "vendor" "vendor-directory" ];
    };
    gvfs = {
      enable = true;
    };
    displayManager = {
      enable = true; # Display Manager
      plasma-login-manager.enable = true; # Plasma Login Manager
    };
  };

### XDG
  xdg = {
    autostart = {
      enable = true;
      install = true;
    };
    icons.enable = true;
    menus.enable = true;
    mime.enable = true;
    portal = {
      enable = true;
      xdgOpenUsePortal = true;
    };
    sounds.enable = true;
    terminal-exec.enable = true;
  };

### ENVIRONMENT
  environment = {
    homeBinInPath = true;
    localBinInPath = true;
    stub-ld = {
      enable = true;
    };
    sessionVariables = {
      # SDL
      SDL_VIDEODRIVER = "wayland";
      SDL_AUDIODRIVER = "pipewire";
      # Shader
      MESA_SHADER_CACHE_MAX_SIZE  = "12G";  # AMD | INTEL
      __GL_SHADER_DISK_CACHE_SIZE = "12000000000"; # NVIDIA
      # Steam
      STEAM_COMPAT_MOUNTS = "/ZIN:/ASH:/I:/II:/III";
      PRESSURE_VESSEL_FILESYSTEMS_RW = "/ZIN:/ASH:/I:/II:/III";
      # Proton
      DXVK_HDR = "1"; # HDR
      PROTON_ADD_CONFIG = "wayland,pipewire,forcenvapi,noxim";
      # Chromium
      NIXOS_OZONE_WL = "1";
      # Distrobox
      DBX_CONTAINER_MANAGER = "podman";
      # PATH
      PATH = [
        "/ZIN/Linux/PATH"
      ];
    };
  };

}
