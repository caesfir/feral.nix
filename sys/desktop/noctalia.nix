{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

### Noctalia Ecosystem

{

  imports = with inputs; [
    noctalia.nixosModules.default         # Noctalia
    noctalia-greeter.nixosModules.default # Noctalia Greeter
    umbriel.nixosModules.default          # Umbriel
    luciole.nixosModules.default          # Luciole
  ];

  programs = {

    noctalia = {              # Noctalia
      enable = true;
      package = inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default;
      systemd = {
        enable  = true;
        target = "umbriel-session.target";
      };
      recommendedServices = {
        enable = true;
      };
    };

    umbriel = {               # Umbriel
      enable = true;
      package = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default;
      portalPackage = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-umbriel;
    };

    luciole = {               # Luciole
      enable = true;
      package = inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default;
    };

  };

  systemd.user.services.noctalia = {
    before = lib.mkForce [ ];
    unitConfig.Before = lib.mkForce "";
  };

}
