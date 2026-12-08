{
  description = "NYANLAUNCHER's dendritic NixOS config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    import-tree.url = "github:denful/import-tree";

    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-wrapper-modules = {
      url = "github:BirdeeHub/nix-wrapper-modules";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    let
      # Searches these paths in ./modules
      globs = [
        "/parts.nix"
        "/features/*.nix"
        "/features/*/default.nix"
        "/hosts/*/default.nix"
        "/users/*.nix"
      ];
      toRegex = builtins.replaceStrings [ "." "*" ] [ "\\." "[^/]*" ];
      regex = builtins.concatStringsSep "|" (map toRegex globs);
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree.match regex ./modules);
}
