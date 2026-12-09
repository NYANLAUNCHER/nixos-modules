# What every host gets.
{ config, ... }:
let
  # inherit (config.flake) overlays;
  inherit (config.flake.modules) nixos;
in
{
  flake.modules.nixos.base =
    { pkgs, ... }:
    {
      imports = [ nixos.hjem ];

      # nixpkgs.overlays = [ overlays.default ];
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      # Default Timezone & Locale; Change per-host
      time.timeZone = "America/Chicago";
      i18n.defaultLocale = "en_US.UTF-8";

      environment.systemPackages = with pkgs; [
        git
        curl
        btop
        fd
        jq
        ripgrep-all
      ];
    };
}
