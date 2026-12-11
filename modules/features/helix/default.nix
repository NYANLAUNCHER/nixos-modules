{...}: {
  flake.wrappers.helix =
    { wlib, pkgs, ... }: let
      helixConfig = ''${(pkgs.runCommand "helix-config" {} ''
        mkdir -p $out/helix
        cp -r ${./config}/. $out/helix/
      '')}/helix'';
    in {
      imports = [ wlib.modules.default ];
      #  Helix Pacakge
      package = pkgs.steelix;
      # flags = { "--config" = "${helixConfig}/config.toml"; };
      env = {
        HELIX_CONFIG_DIR = "${helixConfig}";
        XDG_CONFIG_HOME = {
          data = "\${HELIX_CONFIG_DIR}/..";
          esc-fn = wlib.escapeShellArgWithEnv;
        };
      };
      # Language servers, visible to this helix only.
      runtimePkgs = (with pkgs; [
        # Utils
        xxd tree-sitter
        # Steel
        steel # provides: steel cargo-steel-lib forge repl-connect steel-language-server
        # Nix
        nixd nixdoc
        # Shell Scripting
        shellcheck
        checkbashisms
        bash-language-server
        # Lua
        lua lua-language-server luarocks
        # C/C++
        clang-tools
        # Rust
        rustc
        cargo
        rust-analyzer
        taplo
        lldb
        # Personal-Knowledge-Management
        markdown-oxide
        typst tinymist
        # CSS
        vscode-css-languageserver
      ]);
    };

  flake.modules.nixos.helix = {...}: {};
}
