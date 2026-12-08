# The default WSL user.
{
  flake.modules.nixos.user-nixos = {
    users.users.nixos = {
      isNormalUser = true;
      extraGroups = [ "wheel" ];
    };

    hjem.users.nixos.enable = true;
  };
}
