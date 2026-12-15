{ inputs, config, ... }: let
  inherit (config.flake.modules) nixos;
in {
  # INFO: This module should only be responsible for setting up the desktop (environment).
  # ./base.nix and ./shell.nix are responsible for installing the standard package set.
  flake.modules.nixos.desktop =
    { pkgs, lib, ... }: let
      niri-package = inputs.niri-flake.packages.${pkgs.stdenv.hostPlatform.system}.niri-unstable;
      # Default wallpaper for all users
      wallpaper = ./_assets/wallpaper.png;
      # Path in home dir to the current wallpaper file/link
      wallpaperFile = ".local/state/wallpaper";
      set-wallpaper = pkgs.writeShellApplication {
        name = "set-wallpaper";
        runtimeInputs = (with pkgs; [ coreutils systemd ]);
        text = ''
          wp="$HOME/${wallpaperFile}"
          if [[ $# -eq 0 ]]; then
            ln -sfn -- "${wallpaper}" "$wp"
            systemctl --user restart wallpaper.service
            exit 0
          fi
          if [[ $# -ne 1 ]]; then
            echo "Usage: set-wallpaper [image-path]"
            exit 1
          fi
          wallpaper="$(realpath -e -- "$1")"
          if [[ ! -f "$wallpaper" ]]; then
            echo "Error: Not a valid image file"
            exit 1
          fi
          mkdir -p "$(dirname "$wp")"
          ln -sfn -- "$wallpaper" "$wp"
          systemctl --user restart wallpaper.service
          echo "Wallpaper changed to: $wallpaper"
        '';
      };

      launcherConfig = ''
        [main]
        font=JetBrainsMono Nerd Font:size=12
        width=45
        horizontal-pad=20
        vertical-pad=12
        inner-pad=8

        [colors]
        background=1e1e2eff
        text=cdd6f4ff
        match=89b4faff
        selection=313244ff
        selection-text=cdd6f4ff
        selection-match=89b4faff
        border=89b4faff

        [border]
        width=2
        radius=8
      '';
      launcher = pkgs.writeShellApplication {
        name = "launcher";
        runtimeInputs = (with pkgs; [ coreutils systemd ]);
        text = ''
          set -euo pipefail
          config=$(mktemp)
          trap 'rm -f "$config"' EXIT
          cat > "$config" <<'EOF'
            ${launcherConfig}
          EOF
          fuzzel --config "$config"
        '';
      };
      shell-launcher = pkgs.writeShellApplication {
        name = "shell-launcher";
        runtimeInputs = (with pkgs; [ coreutils systemd ]);
        text = ''
          set -euo pipefail
          config=$(mktemp)
          trap 'rm -f "$config"' EXIT
          cat > "$config" <<'EOF'
            ${launcherConfig}
          EOF
          cmd=$({
            for dir in $(printf '%s' "$PATH" | tr ':' ' '); do
              [ -d "$dir" ] || continue
              for file in "$dir"/*; do
                [ -f "$file" ] && [ -x "$file" ] || continue
                name=''${file##*/}
                case "$name" in
                    [!a-zA-Z]*) continue ;;
                esac
                printf '%s\n' "$name"
              done
            done
          } | sort -u | fuzzel --config "$config" --dmenu)
          $cmd
        '';
      };

      # WebCam
      obsbot-linux = pkgs.callPackage ../../pkgs/obsbot-linux.nix {};
    in {
      imports = [
        # nixos.niri
        nixos.quickshell
        nixos.autoscroll
      ];

      environment.systemPackages = [ set-wallpaper launcher shell-launcher obsbot-linux ] ++ (with pkgs; [
        wl-clipboard
        xwayland-satellite
        fuzzel swaylock # from niri/default.nix
      ]);

      # TODO: Using unwrapped version of Niri til I can make nice config 
      programs.niri.enable = true;
      programs.niri.package = niri-package;
      environment.sessionVariables.NIXOS_OZONE_WL = "1"; # Electron apps on Wayland

      # Wallpaper Service
      systemd.user.services.wallpaper = {
        description = "Wayland wallpaper service";
        wantedBy = [ "graphical-session.target" ];
        after = [ "graphical-session.target" ];
        partOf = [ "graphical-session.target" ];
        serviceConfig = {
          ExecStart = "${pkgs.writeShellScript "swaybg-start" ''
            WALLPAPER="$HOME/${wallpaperFile}"
            if [ -f "$WALLPAPER" ]; then
              ${lib.getExe pkgs.swaybg} -m fill -i "$WALLPAPER"
            else
              ${lib.getExe pkgs.swaybg} -m fill -i "${wallpaper}"
            fi
          ''}";
          Restart = "on-failure";
        };
      };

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
