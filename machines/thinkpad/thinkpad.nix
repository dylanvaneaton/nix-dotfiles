{ ... }:

{
  imports = [ ./hardware-configuration.nix ];
  
  boot = {
    loader.limine = {
      enable = true;
      biosSupport = true;
    };
  };

  networking.hostName = "thinkpad";
  system.stateVersion = "26.11";
  home-manager.users.dylan.home.stateVersion = "26.11";
}