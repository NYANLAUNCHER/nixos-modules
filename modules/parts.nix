# Flake-level plumbing.
{ inputs, config, ... }:
{
  imports = [
    inputs.flake-parts.flakeModules.modules # flake.modules.nixos.<name>
    inputs.nix-wrapper-modules.flakeModules.wrappers # flake.wrappers.<name>
  ];
  systems = [
    "x86_64-linux"
    # "aarch64-linux"
  ];
}
