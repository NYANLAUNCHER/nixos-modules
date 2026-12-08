# Wrapper (nix run .#ghostty) plus the NixOS feature that installs it.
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
      hjem.extraModules = [ { packages = [ pkgs.nl.ghostty ]; } ];
    };
}
