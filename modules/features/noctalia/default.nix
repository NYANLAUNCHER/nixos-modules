{ self, inputs, ... }:
{
  flake.wrappers.noctalia =
    { wlib, lib, ... }:
    {
      imports = [ wlib.wrapperModules.noctalia ];

      settings = lib.recursiveUpdate (fromTOML (builtins.readFile ./config/config.toml)) {
        wallpaper.default.path = "${../_assets/wallpaper.png}";
      };
    };

  flake.modules.nixos.noctalia =
    { pkgs, ... }: let
      selfPkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      hjem.extraModules = [ { packages = [ selfPkgs.noctalia ]; } ];

      # Back the network, bluetooth, battery and power-profile widgets.
      networking.networkmanager.enable = true;
      hardware.bluetooth.enable = true;
      services.upower.enable = true;
      services.power-profiles-daemon.enable = true;
    };
}
