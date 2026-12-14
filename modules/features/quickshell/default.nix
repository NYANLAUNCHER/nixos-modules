{ inputs, ... }: {
  flake.modules.nixos.quickshell =
    { pkgs, lib, ... }: let
      quickshell = inputs.quickshell-flake.packages.${pkgs.stdenv.hostPlatform.system}.default;

      dependencies = with pkgs; [
        bash
        coreutils
        dconf # Colors.qml reads/watches the darkman color-scheme key
        gawk
        lsof
        ripgrep
        procps
        util-linux
      ];

      QML2_IMPORT_PATH = lib.concatStringsSep ":" [
        "${quickshell}/lib/qt-6/qml"
        "${pkgs.kdePackages.qtdeclarative}/lib/qt-6/qml"
        "${pkgs.kdePackages.kirigami.unwrapped}/lib/qt-6/qml"
      ];

      # One process per component, so a crash in one does not take the others down.
      # notifd owns the D-Bus notification name and the client socket. The others
      # reconnect to it on their own.
      mkService =
        name: extra:
        lib.recursiveUpdate {
          enable = true;
          description = "Quickshell ${name}";
          partOf = [
            "tray.target"
            "graphical-session.target"
          ];
          wantedBy = [ "graphical-session.target" ];
          after = [ "graphical-session.target" ];
          path = dependencies; # searches for /bin and /sbin in deps
          environment = {
            inherit QML2_IMPORT_PATH;
            QSG_RHI_BACKEND = "vulkan";
          };
          serviceConfig = {
            ExecStart = "${lib.getExe quickshell} -p %h/.config/quickshell/${name}.qml";
            Restart = "on-failure";
          };
        } extra;

      quickshell-units = {
        # A stale socket file left by a crash would block notifd from binding.
        quickshell-notifd = mkService "notifd" {
          preStart = "${pkgs.coreutils}/bin/rm -f %t/qs-notifd.sock";
        };
        quickshell-bar     = mkService "bar" { };
        quickshell-sidebar = mkService "sidebar" { };
        quickshell-osd     = mkService "osd" { };
      };

      restart-quickshell = pkgs.writeShellApplication {
        name = "restart-quickshell";
        runtimeInputs = (with pkgs; [ coreutils systemd ]);
        text = let
          units = (builtins.attrNames quickshell-units);
        in ''
          ${lib.concatMapStringsSep "\n" (name: ''
            printf "Restarting unit: \033[1;32m%s\033[0m\n" "${name}.service"
            systemctl --user restart ${lib.escapeShellArg "${name}.service"}
          '') units}
        '';
      };

      stop-quickshell = pkgs.writeShellApplication {
        name = "stop-quickshell";
        runtimeInputs = (with pkgs; [ coreutils systemd ]);
        text = let
          units = (builtins.attrNames quickshell-units);
        in ''
          ${lib.concatMapStringsSep "\n" (name: ''
            printf "Stopping unit: \033[1;32m%s\033[0m\n" "${name}.service"
            systemctl --user stop ${lib.escapeShellArg "${name}.service"}
          '') units}
        '';
      };
    in {
      environment.systemPackages = [ quickshell restart-quickshell stop-quickshell ];
      environment.sessionVariables = { inherit QML2_IMPORT_PATH; };
      systemd.user.services = quickshell-units;
      # Back the network, bluetooth, battery and power-profile widgets.
      networking.networkmanager.enable = true;
      hardware.bluetooth.enable = true;
      services.upower.enable = true;
      services.power-profiles-daemon.enable = true;
    };
}
