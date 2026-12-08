# nixconf

Dendritic NixOS config: flake-parts, import-tree, hjem, nix-wrapper-modules.

## Add an app

Create `modules/features/<app>/default.nix`:

    {
      flake.wrappers.<app> = { wlib, pkgs, ... }: {
        imports = [ wlib.modules.default ];
        package = pkgs.<app>;
        flags."--config" = "${./config/<file>}";   # whatever the app accepts
      };

      flake.modules.nixos.<app> = { pkgs, ... }: {
        hjem.extraModules = [ { packages = [ pkgs.nl.<app> ]; } ];
      };
    }

Then add `nixos.<app>` to the `imports` of a feature or to a host's `modules`.
There is no import list to maintain for the files themselves.

## Add a user

Copy `modules/users/markiep.nix`, rename `markiep` throughout, then add
`nixos.user-<name>` to a host's `modules`.

## Add a host

Copy `modules/hosts/wsl/`, then change the name in `default.nix` and replace
`hardware.nix` (`nixos-generate-config --show-hardware-config`).
