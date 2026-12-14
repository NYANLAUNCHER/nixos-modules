{ self, ... }: {
  flake.wrappers.zellij =
    { wlib, lib, pkgs, ... }: let
      configDir = ./.;
      shell = self.wrappers.shell.wrap { inherit pkgs; };
    in {
      imports = [ wlib.modules.default ];
      package = pkgs.zellij;
      escapingFunction = wlib.escapeShellArgWithEnv;
      flags = {
        "--config-dir" = "${configDir}";
        #"--default-shell"
      };
      env.SHELL = "${lib.getExe shell}";
    };
}
