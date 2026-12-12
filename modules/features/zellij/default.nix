{...}: {
  flake.wrappers.zellij =
    { wlib, lib, pkgs, ... }: rec {
      imports = [ wlib.modules.default ];
      package = pkgs.zellij;
      flags = { "--config-dir" = "${./config}"; };
      # runShell = [ "echo" "${package}" ];
      # argv0type = command: ''
      #   cmd="${lib.getExe package}"
      #   if [ -n "$ZELLIJ_SHELL" ]; then
      #     $cmd --config-dir ${./config} options --default-shell $ZELLIJ_SHELL
      #   else
      #     $cmd --config-dir ${./config}
      #   fi
      # '';
    };
}
