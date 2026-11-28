{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

{

  imports = with inputs; [
    chaotic.nixosModules.default  # Chaotic Nyx
  ];

  chaotic = {
    nyx = {
      cache = {
        enable = true;
      };
      nixPath = {
        enable = true;
      };
      overlay = {
        enable = true;
      };
      registry = {
        enable = true;
      };
    };
  };

}
