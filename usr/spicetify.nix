{ config, lib, pkgs, options, modulesPath, inputs, self, username, hostname, system, timezone, storage, ... }:

# let
#   spicePkgs = inputs.spicetify.legacyPackages.${pkgs.stdenv.hostPlatform.system};
# in

{

#   imports = with inputs; [
#     spicetify.homeManagerModules.spicetify
#   ];
#
#   programs.spicetify = {
#     enable = false;
#     wayland = true;
#     enabledExtensions = with spicePkgs.extensions; [
#       adblockify
#     ];
# #     theme = {
# #       homeConfig = true;
# #       injectCss = true;
# #       injectThemeJs = true;
# #       overwriteAssets = true;
# #       replaceColors = true;
# #     };
#   };

}
