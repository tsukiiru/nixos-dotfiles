{ ... }: {
  services.cliphist = {
    enable = true;
    systemdTargets = [ "config.wayland.systemd.target" ];
    allowImages = true;

    extraOptions = [
      "-max-dedupe-search"
      "10"
      "-max-items"
      "500"
    ];
  };
}
