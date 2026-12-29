{
  den.aspects.error.programs.niri = {
    nixos = { lib, ... }: {
      programs.niri.enable = true;
      services.displayManager.defaultSession = lib.mkForce "niri";
    };

    homeManager = { pkgs, ... }: {
      home.packages = [ pkgs.xwayland-satellite pkgs.kdePackages.polkit-kde-agent-1 ];

      xdg.configFile.niri = {
        source = ./config;
        recursive = true;
      };
    };
  };
}
