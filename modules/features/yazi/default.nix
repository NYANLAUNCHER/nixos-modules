{...}: {
  flake.wrappers.yazi =
    { wlib, pkgs, ... }: {
      imports = [ wlib.modules.default ];
      package = pkgs.yazi;
      env = {
        YAZI_CONFIG_HOME="${./config}";
      };
    };

  flake.modules.nixos.yazi = {...}: { };
}
