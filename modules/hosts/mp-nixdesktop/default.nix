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
        networking.networkmanager.enable = true;
        networking.hostName = "mp-nixdesktop"; # Define your hostname.
        time.timeZone = "America/Chicago";
        time.hardwareClockInLocalTime = true;

        boot.loader.systemd-boot.enable = false;
        boot.loader.efi = {
          canTouchEfiVariables = true;
          efiSysMountPoint = "/boot";
        };
        boot.loader.grub = {
          enable = true;
          devices = [ "nodev" ];
          efiSupport = true;
          useOSProber = true;
          extraEntries = ''
            menuentry "UEFI Firmware Settings" {
              fwsetup
            }
          '';
          extraConfig = ''
            GRUB_TIMEOUT= -1
          '';
        };

        system.stateVersion = "25.11";
      }
    ];
  };
}
