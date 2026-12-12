{ self, ... }: {
  # Provides interactive shell with my wrapped packages
  # Run with `nix run ~/.nixos#shell`
  # TODO:
  # ENV: ZELLIJ_SHELL="" # Will disable loading this shell in Zellij, see: ./zellij/default.nix
  # ENV: NIX_SHELL_UNWRAP=0 # 1, will use the unwrapped variants of my packages
  flake.wrappers.shell =
    { wlib, lib, pkgs, ... }: let
      # Creates set with attributes following: <app> = self.wrappers.<app>.wrap { inherit pkgs; }
      selfPkgs = lib.mapAttrs (_: wrapper: wrapper.wrap { inherit pkgs; }) self.wrappers;
      package = selfPkgs.bash;
    in {
      imports = [ wlib.modules.default ];
      # Interactive shell to use
      inherit package;
      # Expand environment variables
      escapingFunction = wlib.escapeShellArgWithEnv;
      env = rec {
        PATH = "$PATH:${./_assets/bin}";
        SHELL = lib.getExe package;
        ZELLIJ_SHELL = "${pkgs.writeShellScript "zellij-shell" ''
          nix run ${../..}#shell
        ''}";

        # XDG Base Directories:
        XDG_CONFIG_HOME = "$HOME/.config";
        XDG_CACHE_HOME = "$HOME/.cache";
        XDG_DATA_HOME = "$HOME/.local/share";
        XDG_STATE_HOME = "$HOME/.local/state";

        # XDG User Directories:
        XDG_DOWNLOAD_DIR = "$HOME/tmp";
        XDG_DOCUMENTS_DIR = "$HOME/files";
        XDG_PROJECTS_DIR = "$HOME/src";
        # Media
        XDG_MUSIC_DIR = "${music}";
        XDG_PICTURES_DIR = "${imgs}";
        XDG_VIDEOS_DIR = "${vids}";
        # Bloat:
        XDG_DESKTOP_DIR = "$HOME/.desktop";
        XDG_TEMPLATES_DIR = "$HOME/.attic/templates";
        XDG_PUBLICSHARE_DIR = "$HOME/.attic/public";

        # Default Programs:
        EDITOR = lib.getExe selfPkgs.helix;
        OPENER = "xdg-open";
        PAGER = "less";
        LESSHISTFILE = "$XDG_CACHE_HOME/less/history";

        # Directory Shortcuts:
        # config
        cfg = "$XDG_CONFIG_HOME";
        # downloads
        dl = "$XDG_DOWNLOAD_DIR";
        # media
        media = "$HOME/media";
        imgs = "${media}/imgs";
        audio = "${media}/audio";
        music = "${media}/music";
        vids = "${media}/vids";
        # source code
        src = "$XDG_PROJECTS_DIR";
        # documents
        files = "$XDG_DOCUMENTS_DIR";
        # notes
        nt = "$HOME/notes"; # links to $XDG_DOCUMENTS_DIR/.notes
        TODO = "$nt/TODO.md";
      };
      # Manually choose which programs should be included
      runtimePkgs = (with selfPkgs; [ # wrapped packages
        bash
        helix
        yazi
        zellij
      ]) ++ (with pkgs; [ # packages from nixpkgs
        btop ripgrep-all fd jq
      ]);
    };

  flake.modules.nixos.shell = {...}: { };
}
