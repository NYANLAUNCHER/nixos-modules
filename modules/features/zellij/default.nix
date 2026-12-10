{...}: {
  flake.wrappers.zellij =
    { wlib, pkgs, ... }: {
      imports = [ wlib.modules.default ];
      package = pkgs.zellij;
      flags = {
        "--config-dir" = "${./config}";
      };
    };

  flake.modules.nixos.zellij = {...}: { };
}
