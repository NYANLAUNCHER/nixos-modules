# PLACEHOLDER. Replace this whole file, on the machine itself, with:
#   nixos-generate-config --show-hardware-config > modules/hosts/mp-nixos/hardware.nix
{
  warnings = [ "mp-nixos: hardware.nix is still the placeholder. Do not switch to this build." ];

  nixpkgs.hostPlatform = "x86_64-linux";
  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };
  fileSystems."/boot" = {
    device = "/dev/disk/by-label/boot";
    fsType = "vfat";
  };
}
