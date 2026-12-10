{...}: {
  services.immich = {
    ## TO-DO: Reenable
    machine-learning.enable = false;
    enable = true;
    port = 2283;
    openFirewall = true;
    host = "0.0.0.0";
  };
}
