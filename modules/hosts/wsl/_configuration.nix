# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

# NixOS-WSL specific options are documented on the NixOS-WSL repository:
# https://github.com/nix-community/NixOS-WSL

{ config, lib, pkgs, ... }:

{
  imports = [
    # include NixOS-WSL modules
    <nixos-wsl/modules>
  ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true;

  wsl.enable = true;
  wsl.defaultUser = "nixos";
  services.dbus.implementation = "dbus";

  programs.nix-ld.enable = true;

  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia.open = true;

  hardware.nvidia-container-toolkit = {
    enable = true;
    mount-nvidia-executables = false;
  };
  
  # Ensure CUDA toolkit is available for compilation/runtime
  systemd.services.ollama.environment = {
    CUDA_PATH = "${pkgs.cudatoolkit}";
    LD_LIBRARY_PATH = "/usr/lib/wsl/lib";
  };

  systemd.services.ollama.serviceConfig.DeviceAllow = lib.mkForce [
    "/dev/dxg"
  ];
  
  services.ollama = {
    enable = true;
    loadModels = [ "gemma4:12b" ];
    package = pkgs.ollama-cuda;
  };

  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    guiAddress = "127.0.0.1:8385";#8384 -> 8385
  };

  virtualisation.docker = {
    enable = true;
  };
  users.users.nixos.extraGroups = [ "docker" ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.05"; # Did you read the comment?
}
