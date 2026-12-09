{ self, inputs, ... }:
{
  flake.wrappers.niri =
    { wlib, pkgs, ... }:
    {
      imports = [ wlib.wrapperModules.niri ];

      # `niri validate` runs on this file at build time.
      "config.kdl".content = builtins.readFile ./config/config.kdl;
      runtimePkgs = [ pkgs.xwayland-satellite ]; # X11 apps
    };

  flake.modules.nixos.niri =
    { pkgs, ... }: let
      selfPkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      programs.niri = {
        enable = true;
        package = selfPkgs.niri;
      };
      environment.sessionVariables.NIXOS_OZONE_WL = "1"; # Electron apps on Wayland
    };
}
