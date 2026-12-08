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
        nixos.ghostty
        nixos.helix
        nixos.niri
        nixos.noctalia
      ];

      services.displayManager.gdm.enable = true; # login screen
      environment.systemPackages = [
        pkgs.nl.ghostty
        pkgs.nl.noctalia
      ];

      programs.niri.enable = true;
      programs.niri.package = pkgs.nl.niri;
      preferences.autostart = [pkgs.nl.noctalia];

      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        pulse.enable = true;
      };

      fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
    };

  flake.modules.nixos.gnome =
    { pkgs, ... }:
    let
      wallpaper = "file://${./_assets/gruvbox-mountain-village.png}";
    in
    {
      services.displayManager.gdm.enable = true;
      services.desktopManager.gnome.enable = true;

      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        pulse.enable = true;
      };

      networking.networkmanager.enable = true;

      fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

      # A default the user can still change in GNOME Settings.
      programs.dconf.profiles.user.databases = [
        {
          settings."org/gnome/desktop/background" = {
            picture-uri = wallpaper;
            picture-uri-dark = wallpaper;
          };
        }
      ];
    };
}
