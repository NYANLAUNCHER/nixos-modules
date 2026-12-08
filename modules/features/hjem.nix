# Loads hjem. Features that configure every user's home use hjem.extraModules.
{ inputs, ... }: {
  flake.modules.nixos.hjem = {
    imports = [ inputs.hjem.nixosModules.default ];
  };
}
