{
  flake.modules.nixos.user-markiep = {
    users.users.markiep = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "networkmanager"
      ];
    };

    # Files and packages only this user gets go here.
    hjem.users.markiep.enable = true;
  };
}
