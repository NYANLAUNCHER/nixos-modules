{ inputs, config, ... }: let
  inherit (config.flake.modules) nixos;
in {
  # INFO: This module should only be responsible for setting up the desktop (environment).
  # ./base.nix and ./shell.nix are responsible for installing the standard package set.
  flake.modules.nixos.desktop =
    { pkgs, lib, ... }: let
      # selfPkgs = inputs.flake.packages.${pkgs.stdenv.hostPlatform.system};
      niri-package = inputs.niri-flake.packages.${pkgs.stdenv.hostPlatform.system}.niri-unstable;
    in {
      imports = [
        # TODO: Using unwrapped version of Niri til I can make nice config 
        # nixos.niri
        # nixos.noctalia
        nixos.quickshell
        nixos.autoscroll
      ];

      programs.niri.enable = true;
      programs.niri.package = niri-package;
      environment.sessionVariables.NIXOS_OZONE_WL = "1"; # Electron apps on Wayland

      environment.systemPackages = (with pkgs; [ xwayland-satellite fuzzel swaylock ]);

      services.greetd = {
        enable = true;
        useTextGreeter = true;
        settings.default_session = {
          # TODO: Using unwrapped version of Niri til I can make nice config 
          command = "${lib.getExe' pkgs.tuigreet "tuigreet"} --background matrix --time --issue --remember --cmd ${lib.getExe' niri-package "niri-session"}";
          user = "greeter";
        };
      };
      systemd.user.services.niri.enableDefaultPath = false;

      security.polkit.enable = true; # polkit
      services.gnome.gnome-keyring.enable = true; # secret service

      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        pulse.enable = true;
      };

      fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
    };
}
