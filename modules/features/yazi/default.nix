{ self, inputs, ... }:
{
  flake.wrappers.yazi =
    { wlib, pkgs, ... }:
    {
      imports = [ wlib.modules.default ];
      #  Helix Pacakge
      package = pkgs.yazi;
      # flags."--config" = "${./config}";
      # runtimePkgs = (with pkgs; []);
    };

  flake.modules.nixos.yazi =
    { pkgs, ... }: {
    };
}
