{ self, ... }: {
  # Provides interactive shell with my wrapped packages
  flake.wrappers.shell =
    { wlib, lib, pkgs, ... }: let
      # Creates set with attributes following: <app> = self.wrappers.<app>.wrap { inherit pkgs; }
      selfPkgs = lib.mapAttrs (_: wrapper: wrapper.wrap { inherit pkgs; }) self.wrappers;
    in {
      imports = [ wlib.modules.default ];
      # Interactive shell to use
      package = selfPkgs.bash;
      env = {
        EDITOR = "${selfPkgs.helix}/bin/hx";
        PATH = "${./_assets/bin}";
      };
      runtimePkgs = (with selfPkgs; [
        bash
        helix
        yazi
        zellij
      ]) ++ (with pkgs; [
        btop ripgrep-all fd jq
      ]);
    };

  flake.modules.nixos.shell = {...}: { };
}
