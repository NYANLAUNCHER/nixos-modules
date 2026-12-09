{ self, config, ... }: let
  inherit (config.flake.modules) nixos;
in {
  flake.modules.nixos.desktop =
    { pkgs, ... }: let
      selfPkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      imports = [
        nixos.ghostty
        nixos.helix
        nixos.niri
        nixos.noctalia
      ];

      services.greetd = {
        enable = true;
        useTextGreeter = true;
        settings.default_session = {
          # Single-line string: greetd splits `command` itself, so no trailing newline.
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
