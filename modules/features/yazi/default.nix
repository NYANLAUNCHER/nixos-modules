{ self, inputs, ... }:
{
  flake.wrappers.yazi =
    { wlib, pkgs, ... }:
    {
      imports = [ wlib.modules.default ];
      #  Helix Pacakge
      package = pkgs.yazi;
      # flags."--config" = "";
      # runtimePkgs = (with pkgs; []);
    };

  flake.modules.nixos.yazi =
    { pkgs, ... }: {
      hjem.extraModules = [
        {
          packages = [ self.packages.helix ];
          xdg.config.files.helix.source = ./config;
        }
      ];
    };
}
