{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

{

  specialisation = {

    Zen = { # Zen
      inheritParentConfig = true;
      configuration = {
        boot = { # Boot
          kernel = {
            enable = true;
            sysctl = lib.mkForce {
              "vm.max_map_count" = 2147483642;
            };
          };
          kernelPackages = lib.mkForce pkgs.linuxPackages_zen;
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
            kernelModules = [
            "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" # NVIDIA
            ];
            availableKernelModules = [ "xhci_pci" "nvme" "ahci" "usbhid" "uas" "usb_storage" "sd_mod" ];
          };
          blacklistedKernelModules = [
            "nouveau"
          ];
          loader = {
            grub = {
              configurationName = lib.mkForce "Zen";
            };
          };
        };  # Boot
        services = { # Services
          scx-loader = {
            enable = true;
            config = {
              default_sched = "scx_lavd";
              default_mode = 0;
            };
          };
        }; # Services
      };
    };  # Zen


    Anti-Cheat = { # Anti-Cheat
      inheritParentConfig = true;
      configuration = {
        boot = { # Boot
          kernel = {
            enable = true;
            sysctl = lib.mkForce {
              "vm.max_map_count" = 2147483642;
            };
          };
          kernelPackages = lib.mkForce pkgs.linuxPackages_latest;
          kernelParams = [
          "quiet" "splash"
          "clocksource=tsc" "tsc=reliable" "random.trust_cpu=on"
          "nosgx" "tsx=on" "nowatchdog" "split_lock_detect=off"
          "iommu=on" "amd_iommu=on" "intel_iommu=on"
          "mitigations=off"
          ];
          loader = {
            grub = {
              configurationName = lib.mkForce "Anti-Cheat";
            };
          };
        };  # Boot
        services = {
          scx-loader = {
            enable = lib.mkForce false;
          };
        };
      };
    };  # Anti-Cheat

  };

}

# lib.mkForce
