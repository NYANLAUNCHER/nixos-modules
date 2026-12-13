{...}: {
  flake.wrappers.yazi =
    { wlib, pkgs, ... }: let
      configDir = ./.;
    in {
      imports = [ wlib.modules.default ];
      package = pkgs.yazi;
      env = {
        YAZI_CONFIG_HOME="${configDir}";
      };
      runtimePkgs = (with pkgs; [
        exiftool
      ]);
    };
}
