# Base configuration for all hosts
{...}: {
  flake.modules.nixos.base =
    { pkgs, ... }: {
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      # Default Timezone & Locale; Change per-host
      time.timeZone = "America/Chicago";
      i18n.defaultLocale = "en_US.UTF-8";

      # Only put necessary packages here
      environment.systemPackages = (with pkgs; [
        git
        curl
      ]);
    };
}
