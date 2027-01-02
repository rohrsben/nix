{
  den.aspects.autherror.pipewire = {
    nixos = {
      services.pipewire = {
        enable = true;
        pulse.enable = true;
        alsa.enable = true;

        wireplumber.extraConfig."99-disable-bt-suspension" = {
          "monitor.bluez.rules" = [
            {
              matches = [ {"node.name"="~bluez_input.*";} {"node.name"="~bluez_output.*";} ];
              actions.update-props = { "session.suspend-timeout-seconds" = 600; };
            }
          ];
        };
      };

      security.rtkit.enable = true;
    };
  };
}
