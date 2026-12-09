{
  flake.modules.nixos.user-markiep = {
    users.users.markiep = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "networkmanager"
      ];
    };
  };
}
