{...}: {
  flake.wrappers.bash =
    { pkgs, wlib, ... }: {
      imports = [ wlib.modules.default ];
      package = pkgs.bash;
      env = {
        INPUTRC = "${./config}/inputrc";
        BASHRC = "${./config}/bashrc";
      };
      flags = {
        "--rcfile" = "$BASHRC";
      };
    };

  flake.modules.nixos.bash = {...}: { };
}
