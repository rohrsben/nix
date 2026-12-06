{
  den.aspects.autherror.udisks2 = {
    nixos = {
      services.udisks2 = {
        enable = true;
        mountOnMedia = true;
      };
    };
  };
}
