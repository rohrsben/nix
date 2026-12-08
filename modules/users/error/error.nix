{ den, ... }: {
  den.users.error = {
    hosts = [ "autherror" ];
  };

  den.aspects.error = {
    includes = with den.aspects; [
      # user-specific programs
      error.programs._

      # misc
      error.misc._
    ];

    homeManager = { config, ... }: {
      sops.secrets = {
        ssh-gh-rohrsben.path = "${config.home.homeDirectory}/.ssh/gh-rohrsben";
      };
    };

    user = { pkgs, config, ... }: {
      isNormalUser = true;
      shell = pkgs.fish;
      uid = 1000;
      hashedPasswordFile = config.sops.secrets.pass-error.path;
      extraGroups = [ "dialout" "keys" "wheel" "libvirtd" "plugdev" ];
    };

    nixos = {
      fileSystems."lts" = {
        label = "lts";
        mountPoint = "/home/error/lts";
        fsType = "btrfs";
        options = [ "compress" "noatime" ];
      };

      sops.secrets = {
         pass-error.neededForUsers = true;
      };

      # for duckypad
      users.groups.plugdev = { };
    };
  };
}
