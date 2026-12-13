{...}: {
  flake.wrappers.zellij =
    { wlib, pkgs, ... }: let
      configDir = ./.;
    in {
      imports = [ wlib.modules.default ];
      package = pkgs.zellij;
      flags = { "--config-dir" = "${configDir}"; };
      # runShell = [ "echo" "${package}" ];
      # argv0type = command: ''
      #   cmd="${lib.getExe package}"
      #   if [ -n "$ZELLIJ_SHELL" ]; then
      #     $cmd --config-dir ${configDir} options --default-shell $ZELLIJ_SHELL
      #   else
      #     $cmd --config-dir ${configDir}
      #   fi
      # '';
    };
}
