{
  den.aspects.autherror.mouse-bat = {
    nixos = { pkgs, ... }: {
      systemd = {
        timers.mouseBat = {
          description = "mouseBat Timer";
          wantedBy = [ "timers.target" ];
          timerConfig = {
            Unit = "mouseBat.service";
            OnBootSec = "2min";
            OnUnitActiveSec = "2h";
          };
        };

        services.mouseBat = {
          path = [ pkgs.coreutils pkgs.solaar pkgs.ripgrep ];
          script = ''
            set -eu

            echo "Starting"
            outputs="/tmp/script-outputs"

            mkdir -p "$outputs"

            output=$(solaar show G502 | rg --trim --max-count=1 Battery | cut -c 10-11)
            if [ ! -z "$output" ]; then
              echo "Output = $output"
              echo "$output" > "$outputs/mouseBat"
              echo "Wrote to file"
            fi
          '';
          serviceConfig = {
            Type = "oneshot";
            User = "root";
          };
        };
      };
    };
  };
}
