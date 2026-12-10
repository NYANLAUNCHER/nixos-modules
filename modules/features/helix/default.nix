{ self, ... }: {
  flake.wrappers.helix =
    { wlib, pkgs, config, ... }: let
      config_dir = ./config;
    in {
      imports = [ wlib.modules.default ];
      #  Helix Pacakge
      package = pkgs.steelix;
      flags = {
        "--config" = "${config_dir}/config.toml";
      };
      # TODO: Copy config/ as helix/ into the store to be seen by $XDG_CONFIG_HOME
      # env = { # XDG_CONFIG_HOME = "${}"; };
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
  # flake.modules.nixos.helix =
  #   { pkgs, ... }: let
  #     selfPkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
  #   in {
  #     environment.sessionVariables.EDITOR = "${selfPkgs.helix}/bin/hx";
  #   };
}
