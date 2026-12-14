{ self, ... }: {
  flake.wrappers.zellij =
    { wlib, lib, pkgs, ... }: {
      imports = [ wlib.modules.default ];
      package = pkgs.zellij;
      escapingFunction = wlib.escapeShellArgWithEnv;
      flags = {
        "--config-dir" = "${./.}";
      };
      env.SHELL = "${lib.getExe self.packages.${pkgs.stdenv.hostPlatform.system}.shell}";
    };
}
