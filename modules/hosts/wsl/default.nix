{ inputs, config, ... }:
let
  inherit (config.flake.modules) nixos;
in
{
  flake.nixosConfigurations.wsl = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      inputs.nixos-wsl.nixosModules.default
      ./_hardware.nix
      nixos.base
      nixos.helix
      nixos.user-nixos
      {
        networking.hostName = "wsl";
        # Keep the value your current WSL install already uses.
        system.stateVersion = "25.11";
      }
    ];
  };
}
