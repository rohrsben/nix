{
  den.aspects.autherror.nix-config = {
    nixos = { host, pkgs, ... }: {
      nix = {
        package = pkgs.lixPackageSets.latest.lix;
        settings.experimental-features = [ "nix-command" "flakes" ];
        gc = {
          automatic = true;
          options = "--delete-older-than 14d";
        };
        optimise.automatic = true;
      };

      nixpkgs = {
        config.allowUnfree = true;
        hostPlatform = host.system;
      };
    };
  };
}
