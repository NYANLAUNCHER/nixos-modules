# Wrapper (nix run .#helix) plus the NixOS feature that installs it.
{
  flake.wrappers.helix =
    { wlib, pkgs, ... }:
    {
      imports = [ wlib.modules.default ];
      #  Helix Pacakge
      package = pkgs.steelix;
      # flags."--config" = "${./config/config.toml}";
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

  # hx has no flag for languages.toml, so hjem links it into ~/.config.
  flake.modules.nixos.helix =
    { pkgs, ... }:
    {
      hjem.extraModules = [
        {
          packages = [ pkgs.nl.helix ];
          # xdg.config.files."helix/languages.toml".source = ./config/languages.toml;
          xdg.config.files.helix.source = ./config;
        }
      ];
      environment.sessionVariables.EDITOR = "hx";
    };
}
