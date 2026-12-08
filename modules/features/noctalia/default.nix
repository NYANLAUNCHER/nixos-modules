# Noctalia v5: bar, launcher, notifications, lock screen, wallpaper.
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
    { pkgs, ... }:
    {
      hjem.extraModules = [ { packages = [ pkgs.nl.noctalia ]; } ];

      # Back the network, bluetooth, battery and power-profile widgets.
      networking.networkmanager.enable = true;
      hardware.bluetooth.enable = true;
      services.upower.enable = true;
      services.power-profiles-daemon.enable = true;
    };
}
