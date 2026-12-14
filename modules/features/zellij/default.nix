{...}: {
  flake.wrappers.zellij =
    { wlib, pkgs, ... }: let
      configDir = ./.;
    in {
      imports = [ wlib.modules.default ];
      package = pkgs.zellij;
      flags = {
        "--config-dir" = "${configDir}";
      };
    };
}
