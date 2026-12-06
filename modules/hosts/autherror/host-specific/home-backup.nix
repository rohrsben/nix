{
  den.aspects.autherror.home-backup = {
    nixos = { pkgs, ... }: {
      systemd = {
        timers.homeBackup = {
          description = "Backup for /home";
          wantedBy = [ "timers.target" ];
          timerConfig = {
            Unit = "homeBackup.service";
            OnCalendar = "daily";
          };
        };

        # TODO this should probably be python or something
        services.homeBackup = {
          path = [ pkgs.coreutils pkgs.ripgrep pkgs.btrfs-progs pkgs.util-linux ];
          script = ''
            set -eu

            mkdir -p /tmp/homeBackup
            cd /tmp/homeBackup

            fsUUID="c012ace9-006a-4086-9239-4137313eaa6c"

            mkdir -p mnt
            mount -U "$fsUUID" mnt
            backupsDir="mnt/backups/home"

            name="daily-$(date +"%y.%m.%d")"

            btrfs subvolume snapshot -r /home "$name"
            btrfs send "$name" | btrfs receive "$backupsDir"

            cd "$backupsDir"

            while [ "$(ls | rg -c daily)" -gt 3 ]; do
              current="$(ls | rg daily | sort | head -n 1)"
              asWeekly="weekly-''${current: 6:6}$(( ((10#''${current: -2} - 1) / 7) + 1 ))"
              if test -d "$asWeekly"; then
                btrfs subvolume delete "$current"
              else
                mv "$current" "$asWeekly"
              fi
            done

            while [ "$(ls | rg -c weekly)" -gt 3 ]; do
              current="$(ls | rg weekly | sort | head -n 1)"
              asMonthly="monthly-''${current: 7:5}"
              if test -d "$asMonthly"; then
                btrfs subvolume delete "$current"
              else
                mv "$current" "$asMonthly"
              fi
            done

            cd /tmp/homeBackup
            umount mnt
            btrfs subvolume delete "$name"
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
