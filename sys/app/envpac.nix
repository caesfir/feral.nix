{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

{

  environment = {
    systemPackages = lib.flatten
  ## pkgs
      (with pkgs; [
    ## AppImage Override
        (appimage-run.override {
        extraPkgs = pkgs: with pkgs; [
        zstd
        ];
        })
    ## Core
        curl
        wget
    ## Container
        distrobox
    ## Extras
        efibootmgr
    ## File Systems
        btrfs-progs    # BTRFS
        e2fsprogs      # EXT4
        ntfsprogs-plus # NTFS
        exfatprogs     # EXFAT
        dosfstools     # FAT32
        mtools         # FAT32
    ## MSR
        playwright
        typescript
    ## Important
        kitty
    ## KDE
        (with kdePackages; [
          plasma-browser-integration
        ])
    ## inputs
        (with inputs; [
#           nix-alien.packages.${stdenv.hostPlatform.system}.nix-alien                     # Nix Alien
#           nixos-conf-editor.packages.${stdenv.hostPlatform.system}.nixos-conf-editor     # Nix Editor
#           nix-software-center.packages.${stdenv.hostPlatform.system}.nix-software-center # Nix Store
        ])
      ]);
  };

}
