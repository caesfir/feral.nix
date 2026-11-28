{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

{

  home.preferXdgDirectories = true;


  xdg = {
    enable = true;
    localBinInPath = true;
    terminal-exec = {
      enable = true;
    };
    autostart = {
      enable = true;
    };
#     portal = {
#       enable = true;
#       xdgOpenUsePortal = true;
#     };
#     mime = {
#       enable = true;
#     };
#     mimeApps = {
#       enable = true;
#     };
#     cacheHome  = "/.cache";
#     configHome = "/.config";
#     binHome    = "/.local/bin";
#     dataHome   = "/.local/share";
#     stateHome  = "/.local/state";
    userDirs = {
      enable = true;
      setSessionVariables = false;
      createDirectories = true;
      desktop =         "/ZIN/Linux/XDG/Desktop";
      documents =       "/ZIN/Linux/XDG/Documents";
      download =        "/ZIN/Linux/XDG/Downloads";
      music =           "/ZIN/Linux/XDG/Music";
      pictures =        "/ZIN/Linux/XDG/Pictures";
      projects =        "/ZIN/Linux/XDG/Projects";
      publicShare =     "/ZIN/Linux/XDG/Public";
      templates =       "/ZIN/Linux/XDG/Templates";
      videos =          "/ZIN/Linux/XDG/Videos";
    };
  };

}
