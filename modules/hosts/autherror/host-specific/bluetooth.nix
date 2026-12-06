{
  den.aspects.autherror.bluetooth = {
    nixos = {
      hardware.bluetooth = {
        enable = true;
        settings = {
          General = {
            DiscoverableTimeout = 30;
            FastConnectable = true;
          };
        };
      };
    };
  };
}
