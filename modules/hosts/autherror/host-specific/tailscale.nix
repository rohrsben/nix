{
  den.aspects.autherror.tailscale = {
    nixos = {
      services.tailscale = {
        enable = true;
        extraSetFlags = [ "--ssh" ];
      };
    };
  };
}
