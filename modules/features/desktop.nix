{ self, config, ... }: let
  inherit (config.flake.modules) nixos;
in {
  # NOTE: This module should only be responsible for setting up the desktop (environment)
  # base.nix and shell.nix are responsible for installing the standard package set
  flake.modules.nixos.desktop =
    { pkgs, ... }: let
      selfPkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      imports = [
        nixos.niri
        nixos.noctalia
      ];

      services.greetd = {
        enable = true;
        # useTextGreeter = true;
        settings.default_session = {
          # command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd niri-session";
          command = "${selfPkgs.niri}/bin/niri-session";
          user = "markiep";
        };
      };
      systemd.user.services.niri.enableDefaultPath = false;

      security.polkit.enable = true; # polkit
      services.gnome.gnome-keyring.enable = true; # secret service
      security.pam.services.swaylock = {};
      programs.waybar.enable = true; # top bar
      environment.systemPackages = with pkgs; [ fuzzel swaylock mako swayidle ];

      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        pulse.enable = true;
      };

      fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
    };
}
