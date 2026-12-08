# WSL has no generated hardware config; these are its machine settings.
{
  nixpkgs.hostPlatform = "x86_64-linux";
  wsl.enable = true;
  wsl.defaultUser = "nixos";
}
