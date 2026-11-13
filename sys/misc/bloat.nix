{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

{

  programs = {
    xwayland.enable = lib.mkForce false;
  };

  fonts = {
    fontconfig.cache32Bit   = lib.mkForce false; # Force disable 32bit support | Does NOT affect Steam Beta client.
  };

  hardware = {
    graphics.enable32Bit = lib.mkForce false; # Force disable 32bit support | Does NOT affect Steam Beta client.
    sane.enable = false;
  };

### Services
  services = {
    xserver.enable =  lib.mkForce false; # Force disable X Server support. Does NOT affect Wayland DEs and WMs.
    printing.enable = lib.mkForce false; # Force disable Printer support.
    samba.enable =    lib.mkForce false; # File sharing over network.
    orca.enable =     lib.mkForce false; # Accessibility.
    hardware.bolt.enable = lib.mkForce false; # Thunderbolt.
    pipewire.alsa = {
      enable        = lib.mkForce false;
      support32Bit  = lib.mkForce false; # Force disable 32bit support | Does NOT affect Steam Beta client.
    };
    pulseaudio = {
      enable       = lib.mkForce false;
      support32Bit = lib.mkForce false; # Force disable 32bit support | Does NOT affect Steam Beta client.
    };
    jack.alsa = {
      enable       = lib.mkForce false;
      support32Bit = lib.mkForce false; # Force disable 32bit support | Does NOT affect Steam Beta client.
    };
  };

### Documentation
  documentation = {
    enable = false;
    dev.enable = false;
    doc.enable = false;
    info.enable = false;
    man.enable = false;
    nixos.enable = false;
  };

}
