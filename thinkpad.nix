{ ... }:

{
  boot = {
    loader.limine = {
      enable = true;
      biosSupport = true;
    };
  };

  networking.hostName = "thinkpad";
}