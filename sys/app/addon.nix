{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

{

  ### MODULE
  imports = with inputs; [
#     lix-module.nixosModules.default         # Lix Package Manager
    nix-index-database.nixosModules.default # Nix Index Database
  ];

  ### OVERLAY
  nixpkgs.overlays = with inputs; [
#     millennium.overlays.default  # Steam Millennium
  ];

}
