{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

let
  pkgs-small = import inputs.nixpkgs-small {
    inherit system;
    config = pkgs.config;
  };
in

{

  specialisation = {

    Stable = { # Stable
      inheritParentConfig = true;
      configuration = {

        boot = { # Boot
          kernelPackages = lib.mkForce pkgs.linuxPackages_latest;
          loader = {
            grub = {
              configurationName = lib.mkForce "Stable";
            };
          };
        };  # Boot

      };
    };  # Stable

    Experimental = { # Experimental
      inheritParentConfig = true;
      configuration = { # CONF

        boot = { # Boot
          kernelPackages = lib.mkForce pkgs-small.linuxPackages_zen;
          loader = {
            grub = {
              configurationName = lib.mkForce "Experimental";
            };
          };
        };  # Boot

      }; # CONF
    };  # Experimental

  };

}
