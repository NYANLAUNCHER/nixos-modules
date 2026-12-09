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

      services.displayManager.gdm.enable = true; # login screen
      environment.systemPackages = [
        selfPkgs.ghostty
        selfPkgs.noctalia
      ];

      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        pulse.enable = true;
      };

      fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
    };
}
