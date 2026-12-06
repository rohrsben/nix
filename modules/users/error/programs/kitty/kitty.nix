{
  den.aspects.error.programs.kitty = {
    homeManager = { pkgs, ... }: {
      home.packages = [ pkgs.kitty ];
      xdg.configFile.kitty = {
        source = ./config;
        recursive = true;
      };
    };
  };
}
