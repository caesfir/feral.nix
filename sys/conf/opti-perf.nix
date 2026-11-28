{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

{

### Boot
  boot = {
    kernelPackages = pkgs.linuxPackages_zen; # Kernel
    kernelModules = [ "ntsync" ];
    kernelParams = [
    "quiet" "splash"
    "clocksource=tsc" "tsc=reliable" "random.trust_cpu=on"
    "nosgx" "tsx=on" "nowatchdog" "split_lock_detect=off"
    "apparmor=0" "selinux=0" "audit=0"
    "iommu=off" "amd_iommu=off" "intel_iommu=off"
    "mitigations=off"
    ];
    initrd = {
      enable = true;
      kernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];
      availableKernelModules = [ "xhci_pci" "nvme" "ahci" "usbhid" "uas" "usb_storage" "sd_mod" ];
    };
    blacklistedKernelModules = [ "nouveau" ];
    tmp = {
      useTmpfs = true; # Mount /tmp on RAM
    };
    kernel = {
      enable = true;
      sysctl = {
        "vm.max_map_count" = 2147483642; # MAX
      };
    };
  };

### Hardware
  hardware = {
    graphics = {
      enable = true; # Graphics
    };
    cpu = {
      amd = {
        updateMicrocode = true; # AMD Microcode
      };
      intel = {
        updateMicrocode = true; # Intel Microcode
      };
    };
  };

### Services
  services = {

    # ZRAM
    zram-generator = {
      enable = true;
      settings = {
        zram0 = {
          zram-size = 8192;
          compression-algorithm = "zstd";
          swap-priority = 100;
          fs-type = "swap";
        };
      };
    };

    # Scheduler
    scx-loader = {
      enable = true;
      config = {
        default_sched = "scx_lavd";
      };
    };

    # Power Profile
    power-profiles-daemon = {
      enable = true;
    };

    # Power Monitor
    upower = {
      enable = true;
    };

  };

}
