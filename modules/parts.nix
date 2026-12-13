# Flake-level plumbing.
{ inputs, ... }: {
  imports = [
    inputs.flake-parts.flakeModules.modules # flake.modules.nixos.<name>
    inputs.nix-wrapper-modules.flakeModules.wrappers # flake.wrappers.<name>
  ];
  systems = [
    "x86_64-linux"
  ];
}
