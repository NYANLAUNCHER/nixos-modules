{...}: {
  flake.wrappers.bash =
    { pkgs, wlib, ... }: {
      imports = [ wlib.modules.default ];
      package = pkgs.bash;
      # Expand environment variables
      escapingFunction = wlib.escapeShellArgWithEnv;
      env = rec {
        # NOTE: These env vars are acessible to all programs running in this wrapped bash version
        BASH_CONFIG_HOME = "${./config}";
        INPUTRC = "${BASH_CONFIG_HOME}/.inputrc";
        BASHRC = "${BASH_CONFIG_HOME}/.bashrc";
        PROMPT_COMMAND = "${BASH_CONFIG_HOME}/update_prompt";
      };
      flags = {
        "--rcfile" = "$BASHRC";
      };
    };
}
