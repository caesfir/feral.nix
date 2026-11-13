{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

{

  hardware = {
    steam-hardware = {
      enable = true;
    };
  };

  programs = {

  # GameMode
    gamemode = {
      enable = true;
      enableRenice = true;
      settings = {
        general = {
          desiredgov="performance";
          desiredprof="performance";
          softrealtime="on";
          renice=10;
          ioprio=0;
          inhibit_screensaver=1;
          disable_splitlock=1;
        };
        cpu = {
        };
        gpu = {
        };
      };
    };

  # GameScope
    gamescope = {
      enable = true;
      enableWsi = true;
      capSysNice = true;

    # GameScope Arg
      args = [
        "--expose-wayland" # Wayland
        "--backend drm" # Session
        "--rt" # Realtime Scheduling
        "-e" # Steam integration
        "-C 3000" # Cursor Auto-Hide in ms
        "--prefer-vk-device 10de:21c4" # NVIDIA 1660 Super
        "--keep-alive"
      # Display
        "-O DP-3"
        "--generate-drm-mode fixed" # DRM
        "--immediate-flips" # Tearing
        "--adaptive-sync" # VRR
      # HDR
        "--hdr-enabled"
        "--sdr-gamut-wideness 1"
        "--hdr-sdr-content-nits 400"
        "--hdr-itm-enabled"
        "--hdr-itm-sdr-nits 100"
        "--hdr-itm-target-nits 1000"
      ];

    # GameScope Env
      env = {
        __GLX_VENDOR_LIBRARY_NAME = "nvidia";
      };

    }; # GameScope

  # Steam App
      steam = {
      enable = true;
#       package = pkgs.millennium-steam;
      extest.enable = false;

      extraPackages = with pkgs; [

        ];

      gamescopeSession = {
        enable = true;

      # Steam Session
        steamArgs = [
        # Core
          "-console"
          "-showallbetas"
          "-bigpicture"
          "-pipewire"
          "-pipewire-dmabuf"
          "-usepipewireaudio"
        # Features
          "-hardware-updater"
          "-compat-force-slr"
          "-compat-disable-filtering"
        # Performance
          "-no-cef-sandbox"
          "-cef-force-gpu"
          "-cef-use-vulkan"
          "-cef-enable-vaapi"
          "-cef-force-hw-video-decode"
          "-cef-enable-low-delay-live-stream"
        # Logging
          "-nocrashmonitor"
          "-cef-disable-breakpad"
          "-cef-disable-logging"
          "-cef-disable-js-logging"
#         # Workaround
#           "-cef-disable-safe-shutdown-workaround"
#           "-cef-disable-xcomposite-workaround"
#           "-cef-disable-touch-focus-workaround"
#         # Overlay
#           "-disable-overlay-gpu-pri"
#           "-disable-overlay-wait-for-cef-frame"
        ];

      # GameScope Arg
        args = [
          "--expose-wayland" # Wayland
          "--backend drm" # Session
          "--rt" # Realtime Scheduling
          "-e" # Steam integration
          "-C 3000" # Cursor Auto-Hide in ms
          "--prefer-vk-device 10de:21c4" # NVIDIA 1660 Super
          "--keep-alive"
        # Display
          "-O DP-3"
          "--generate-drm-mode fixed" # DRM
          "--immediate-flips" # Tearing
          "--adaptive-sync" # VRR
        # HDR
          "--hdr-enabled"
          "--sdr-gamut-wideness 1"
          "--hdr-sdr-content-nits 200"
          "--hdr-itm-enabled"
          "--hdr-itm-sdr-nits 100"
          "--hdr-itm-target-nits 400"
        ];

      # GameScope Env
        env = {
          __GLX_VENDOR_LIBRARY_NAME = "nvidia";
        };

      }; # GameScope Session

    # Steam Firewall
      remotePlay = {
        openFirewall = true;
      };
      dedicatedServer = {
        openFirewall = true;
      };
      localNetworkGameTransfers = {
        openFirewall = true;
      };

    }; # Steam

  }; # Programs

}
