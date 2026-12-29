{
  den.aspects.error.programs.noctalia = {
    nixos = {
      programs.noctalia = {
        enable = true;
        systemd.enable = true;
        systemd.target = "niri.service";
        recommendedServices.enable = false;
      };
    };

    homeManager = {
      xdg.configFile.noctalia = {
        source = ./config;
        recursive = true;
      };
    };
  };
}
