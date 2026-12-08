# High-level feature: composes the desktop environment out of smaller ones.
{ config, ... }:
let
  inherit (config.flake.modules) nixos;
in
{
  flake.modules.nixos.desktop =
    { pkgs, ... }:
    {
      imports = [
        nixos.niri
        nixos.noctalia
        nixos.ghostty
        nixos.helix
      ];

      services.displayManager.gdm.enable = true; # login screen

      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        pulse.enable = true;
      };

      fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
    };
}
