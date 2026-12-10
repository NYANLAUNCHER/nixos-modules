{ self, ... }: {
  # Provides interactive shell with my wrapped packages
  flake.wrappers.shell =
    { wlib, pkgs, ... }: let
      # selfPkgs = self.wrapperModules;
      selfPkgs = {
        bash = self.wrappers.bash.wrap { inherit pkgs; };
        helix = self.wrappers.helix.wrap { inherit pkgs; };
        yazi = self.wrappers.yazi.wrap { inherit pkgs; };
        zellij = self.wrappers.zellij.wrap { inherit pkgs; };
      };
    in {
      imports = [ wlib.modules.default ];
      package = selfPkgs.bash;
      env = {
        EDITOR = "${selfPkgs.helix}/bin/hx";
      };
      runtimePkgs = (with selfPkgs; [
        bash
        helix
        yazi
        zellij
      ]);
    };
}
