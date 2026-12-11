# The default WSL user.
{
  flake.modules.nixos.user-nixos = {
    users.users.nixos = {
      isNormalUser = true;
      extraGroups = [ "wheel" "docker" ];
    };
  };
}
