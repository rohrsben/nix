{ den, ... }: {
  den.hosts.x86_64-linux.autherror = { };

  den.aspects.autherror = {
    includes = [
      # host-specific
      den.aspects.autherror._

      # stuff from error's aspects
      (den.batteries.user-aspects { users = [ "error" ]; })
    ];

    nixos = {
      imports = [ ./host-specific/_disko-config.nix ];

      programs.ssh.knownHosts = {
        "github.com".publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl";
      };

      users = {
        # TODO look into userborn / sysusers
        mutableUsers = false;
      };
    };
  };
}
