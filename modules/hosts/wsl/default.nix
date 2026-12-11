{ inputs, config, ... }:
let
  inherit (config.flake.modules) nixos;
in
{
  flake.nixosConfigurations.wsl = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      inputs.nixos-wsl.nixosModules.default
      nixos.base
      nixos.shell
      nixos.user-nixos
      ./_configuration.nix
    ];
  };
}
