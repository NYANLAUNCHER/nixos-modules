{ self, ... }:
{
  flake.wrappers.ghostty =
    { wlib, ... }:
    {
      imports = [ wlib.wrapperModules.ghostty ];
      # Interpolating the whole directory keeps relative includes working.
      settings.config-file = "${./config}/config";
    };

  flake.modules.nixos.ghostty =
    { pkgs, ... }: let
      selfPkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      hjem.extraModules = [ { packages = [ selfPkgs.ghostty ]; } ];
    };
}
