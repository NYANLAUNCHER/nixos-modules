{...}: {
  flake.wrappers.bash =
    { pkgs, wlib, ... }: let
      configDir = ./.;
    in {
      imports = [ wlib.modules.default ];
      package = pkgs.bash;
      # Expand environment variables
      escapingFunction = wlib.escapeShellArgWithEnv;
      env = rec {
        # NOTE: These env vars are acessible to all programs running in this wrapped bash version
        BASH_CONFIG_HOME = "${configDir}";
        INPUTRC = "${configDir}/.inputrc";
        BASHRC = "${configDir}/.bashrc";
        PROMPT_COMMAND = "${configDir}/update_prompt";
      };
      flags = {
        "--rcfile" = "$BASHRC";
      };
    };
}
