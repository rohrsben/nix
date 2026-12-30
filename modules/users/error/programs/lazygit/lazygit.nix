{
  den.aspects.error.programs.lazygit = {
    homeManager = { pkgs, ... }: {
      home.packages = [ pkgs.lazygit ];
      xdg.configFile.lazygit = {
        source = ./config;
        recursive = true;
      };
    };
  };
}
