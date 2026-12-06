{
  den.aspects.autherror.firmware-microcode = {
    nixos = {
      hardware = {
        enableRedistributableFirmware = true;
        cpu.intel.updateMicrocode = true;
      };
    };
  };
}
