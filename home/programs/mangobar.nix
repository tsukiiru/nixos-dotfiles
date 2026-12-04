{ ... }: {
  services.mangobar = {
    enable = true;
    systemdTarget = "mango.target";
  };
}
