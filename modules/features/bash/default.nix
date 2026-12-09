{ self, ... }:
{
  flake.wrappers.bash =
    { pkgs, wlib, ... }: {
      imports = [ wlib.modules.default ];
      package = pkgs.bash;
      env = {
        INPUTRC = "${./config}/.inputrc";
        BASHRC = "${./config}/.bashrc";
      };
      flags = {
        "--noprofile" = true;
        "--rcfile" = "$BASHRC";
      };
    };

  flake.modules.nixos.bash =
    { pkgs, ... }: let
      selfPkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      hjem.extraModules = [ { packages = [ selfPkgs.bash ]; } ];
    };
}
