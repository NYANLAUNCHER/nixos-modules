{ self, inputs, ... }:
{
  flake.wrappers.helix =
    { wlib, pkgs, ... }:
    {
      imports = [ wlib.modules.default ];
      #  Helix Pacakge
      package = pkgs.steelix;
      flags = {
        "--config" = "${./config}/config.toml";
        "-w" = "${./config}";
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

  flake.modules.nixos.helix =
    { pkgs, ... }:
    {
      # hjem.extraModules = [
      #   {
      #     packages = [ self.packages.helix ];
      #     # xdg.config.files."helix/languages.toml".source = ./config/languages.toml;
      #     xdg.config.files.helix.source = ./config;
      #   }
      # ];
      environment.sessionVariables.EDITOR = "hx";
    };
}
