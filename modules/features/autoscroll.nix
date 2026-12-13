{...}: {
  flake.modules.nixos.autoscroll =
    { pkgs, ... }: let
      autoscroll = (pkgs.callPackage ../../pkgs/autoscroll-linux.nix {});
    in {
      environment.systemPackages = [ autoscroll ];
      boot.kernelModules = [ "uinput" ];
      users.groups.autoscroll = {};
      users.users.autoscroll = {
        isSystemUser = true;
        group = "autoscroll";
      };
      # Install the upstream udev permissions.
      services.udev.extraRules = ''
        KERNEL=="event*", SUBSYSTEM=="input", ENV{ID_INPUT_MOUSE}=="1", MODE="0660", GROUP="autoscroll", TAG+="systemd"
        KERNEL=="uinput", MODE="0660", GROUP="autoscroll", TAG+="systemd"
      '';

      # Run autoscroll as a system service.
      systemd.services.autoscroll = {
        description = "System-wide mouse autoscroll";

        wantedBy = [ "multi-user.target" ];
        after = [ "systemd-udevd.service" ];
        wants = [ "systemd-udevd.service" ];

        serviceConfig = {
          Type = "simple";

          User = "autoscroll";
          Group = "autoscroll";

          ExecStart = "${autoscroll}/bin/autoscroll -f";

          Restart = "always";
          RestartSec = 2;

          DevicePolicy = "closed";
          DeviceAllow = [
            "/dev/uinput rw"
            "/dev/input/event* r"
          ];

          ProtectHome = true;
          ProtectSystem = "strict";
          PrivateNetwork = true;
          NoNewPrivileges = true;
          MemoryDenyWriteExecute = true;
          LockPersonality = true;
          RestrictNamespaces = true;
          ProtectClock = true;
          ProtectKernelTunables = true;
          ProtectKernelModules = true;
          ProtectKernelLogs = true;
          ProtectControlGroups = true;
        };
      };

      # Declarative configuration.
      environment.etc."autoscroll.conf".text = ''
        mode = rate
        deadzone = 6
        gain = 0.240
        exponent = 1.00
        max_speed = 160.0
        tick_ms = 15
        position_factor = 0.06
        horizontal = true
        invert_v = false
        invert_h = false
      '';
    };
}
