{ self, inputs, ... }:
{
  flake.wrappers.ghostty =
    { wlib, ... }:
    {
      imports = [ wlib.wrapperModules.ghostty ];
      # Interpolating the whole directory keeps relative includes working.
      settings.config-file = "${./config}/config";
    };

  flake.modules.nixos.ghostty =
    { pkgs, ... }:
    {
      hjem.extraModules = [ { packages = [ self.packages.ghostty ]; } ];
    };
}
