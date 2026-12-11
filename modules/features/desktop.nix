{ config, ... }: let
  inherit (config.flake.modules) nixos;
in {
  # Only responsible for setting up desktop (environment)
  # base.nix and shell.nix install the standard package set
  flake.modules.nixos.desktop =
    { pkgs, ... }: {
      imports = [
        nixos.niri
        nixos.noctalia
      ];

      services.greetd = {
        enable = true;
        useTextGreeter = true;
        settings.default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd niri-session";
          user = "greeter";
        };
      };

      environment.systemPackages = [ ];

      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        pulse.enable = true;
      };

      fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
    };
}
