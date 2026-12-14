{ ... }:

{
  imports = [ ./hardware-configuration.nix ];
  
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    blacklistedKernelModules = [ "nouveau" ];
  };

  hardware = {
      nvidia = {
      # necessary
      modesetting.enable = true;
      
      # apparently this can fix some graphical corruption when waking from sleep by saving the entire vram to /tmp/ instead of just essentials.
      powerManagement.enable = false;

      # what allows the gpu to be turned off when not in use. turing or newer req.
      powerManagement.finegrained = false;

      # open module. recommended on turing or newer
      open = true;

      nvidiaSettings = true;

      prime = {
        # specify the bus ids of the gpus for prime
        intelBusId = "PCI:0:2:0";
        nvidiaBusId = "PCI:1:0:0";

        # this prime mode runs everything on intel, then allows an offload command 
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
      };
    };
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  services.asusd.enable = true;
  networking.hostName = "rogtop";
  system.stateVersion = "26.05";
  home-manager.users.dylan.home.stateVersion = "26.05";


}