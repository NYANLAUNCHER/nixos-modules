{...}: {
  flake.wrappers.zellij =
    { wlib, lib, pkgs, ... }: let
      configDir = ./.;
    in {
      imports = [ wlib.modules.default ];
      package = pkgs.zellij;
      flags = {
        "--config-dir" = "${configDir}";
      } // lib.optionalAttrs (builtins.getEnv "ZELLIJ_SHELL" != "") {
        "--default-shell" = {
          data = "\${ZELLIJ_SHELL}";
          esc-fn = wlib.escapeShellArgWithEnv;
        };
      };
    };
}
