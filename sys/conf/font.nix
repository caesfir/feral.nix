{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

{

  fonts = {
    fontconfig = {
      enable = true;
      antialias = true;
      allowBitmaps = true;
      useEmbeddedBitmaps = true;
      includeUserConf = true;
    # Default
      defaultFonts = {
        emoji = [ "Noto Color Emoji" ];
        monospace = [ "Noto Sans Mono" ];
        sansSerif = [ "Noto Sans" ];
        serif = [ "Noto Serif" ];
      };
    # Subpixel
      subpixel = {
        rgba = "rgb";
        lcdfilter = "light";
      };
    # Hinting
      hinting = {
        autohint = true;
        enable = true;
        style = "slight";
      };
    };
    enableDefaultPackages = false;
    packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    liberation_ttf
    dejavu_fonts
    ];
  };

}
