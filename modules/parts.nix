# Flake-level plumbing.
{ inputs, config, ... }:
{
  imports = [
    inputs.flake-parts.flakeModules.modules # flake.modules.nixos.<name>
    inputs.nix-wrapper-modules.flakeModules.wrappers # flake.wrappers.<name>
  ];

  systems = [
    "x86_64-linux"
    "aarch64-linux"
  ];

  # Expose every wrapper as pkgs.nl.<name>, built against the host's own pkgs.
  # flake.overlays.default = final: _prev: {
  #   nl = builtins.mapAttrs (_: wrapper: wrapper.wrap { pkgs = final; }) config.flake.wrappers;
  # };
}
