{
  treeniks.noctalia-greeter.nixos = {
    services.displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        pointer.accel_profile = "flat";
        pointer.accel_speed = "-0.45";
      };
    };
  };
}
