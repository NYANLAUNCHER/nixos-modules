# Flake-level plumbing.
{ inputs, ... }: {
  imports = [
    inputs.flake-parts.flakeModules.modules # flake.modules.nixos.<name>
    inputs.nix-wrapper-modules.flakeModules.wrappers # flake.wrappers.<name>
  ];
  systems = [
    "x86_64-linux"
  ];
  perSystem = { pkgs, ... }: {
    packages.obsbot-linux = pkgs.callPackage ../pkgs/obsbot-linux.nix {};
    packages.autoscroll-linux = pkgs.callPackage ../pkgs/autoscroll-linux.nix {};
  };
}
