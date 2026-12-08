# Hand-edited machine config. Don't overwrite this with nixos-generate-config.
{ config, lib, pkgs, modulesPath, ... }:
{
  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  networking.hostName = "mp-nixdesktop"; # Define your hostname.
  time.timeZone = "America/Chicago";
  time.hardwareClockInLocalTime = true;

  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot = {
    initrd.availableKernelModules = [ "nvme" "xhci_pci" "ahci" "thunderbolt" "usbhid" "sd_mod" ];
    initrd.kernelModules = [ ];
    kernelModules = [ "kvm-amd" ];
    extraModulePackages = [ ];
    kernelParams = [ "resume=UUID=deff0bf9-0283-4c7f-ae88-b1df10c567d1" ];
    kernelPackages = pkgs.linuxPackages_latest;
  };

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/f8f467c6-02a8-4f8a-b7ad-668e68c6e74b";
      fsType = "ext4";
    };

  fileSystems."/home" =
    { device = "/dev/disk/by-uuid/62e338a0-70c2-4811-9573-cf718c05c0cf";
      fsType = "ext4";
    };

  fileSystems."/nix" =
    { device = "/dev/disk/by-uuid/b4da490d-d942-4f33-be7e-8122f6cfd113";
      fsType = "ext4";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/6AD2-D6A8";
      fsType = "vfat";
      options = [ "fmask=0022" "dmask=0022" ];
    };

  swapDevices = [{
    device = "/dev/disk/by-uuid/deff0bf9-0283-4c7f-ae88-b1df10c567d1";
  }];

  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
  # (the default) this is the recommended approach. When using systemd-networkd it's
  # still possible to use this option, but it's recommended to use it in conjunction
  # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
  networking.useDHCP = lib.mkDefault true;
  # networking.interfaces.enp13s0u1.useDHCP = lib.mkDefault true;

  # Load nvidia driver for Xorg and Wayland
  services.xserver.videoDrivers = ["nvidia"];
  hardware = {
    cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
    graphics.enable = true;
    nvidia = {
      open = false;
      nvidiaSettings = true;
      modesetting.enable = true;          # Keep GBM enabled for Wayland
      powerManagement.enable = false;     # Disable dynamic P-states to avoid micro-freezes
      powerManagement.finegrained = true; # Fixes graphical corruption when system is suspended?
      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
        nvidiaBusId = "PCI:1:0:0";
        amdgpuBusId = "PCI:73:0:0";
      };
      package = config.boot.kernelPackages.nvidiaPackages.latest; # Use latest driver
    };
  };
}
