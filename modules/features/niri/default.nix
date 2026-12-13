{ self, inputs, ... }: {
  flake.wrappers.niri =
    { wlib, pkgs, ... }: let
      package = inputs.niri-flake.packages.${pkgs.stdenv.hostPlatform.system}.niri-unstable;
    in {
      imports = [ wlib.wrapperModules.niri ];
      inherit package;
      # `niri validate` runs on this file at build time.
      "config.kdl".content = builtins.readFile ./config.kdl;
      runtimePkgs = (with pkgs; [
        xwayland-satellite # support X11 apps
        fuzzel
        swaylock
      ]);
    };

  flake.modules.nixos.niri =
    { pkgs, ... }: let
      selfPkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      programs.niri.enable = true;
      programs.niri.package = selfPkgs.niri;
      environment.sessionVariables.NIXOS_OZONE_WL = "1"; # Electron apps on Wayland
    };
}
