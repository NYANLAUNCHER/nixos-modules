{ inputs, config, ... }: let
  inherit (config.flake.modules) nixos;
in {
  flake.nixosConfigurations.mp-nixdesktop = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      ./_hardware.nix
      nixos.base
      nixos.desktop
      nixos.user-markiep
      {
        boot.loader.efi.canTouchEfiVariables = true;
        boot.loader.grub = {
          enable = true;
          devices = [ "nodev" ];
          efiSupport = true;
          useOSProber = true;
        };

        system.stateVersion = "25.11";
      }
    ];
  };
}
