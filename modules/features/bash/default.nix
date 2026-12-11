{...}: {
  flake.wrappers.bash =
    { pkgs, wlib, ... }: {
      imports = [ wlib.modules.default ];
      package = pkgs.bash;
      # NOTE: These env vars are acessible to all programs running in this wrapped bash version
      env = {
        INPUTRC = "${./config}/inputrc";
        BASHRC = "${./config}/bashrc";
      };
      flags = {
        "--rcfile" = "$BASHRC";
      };
    };
}
