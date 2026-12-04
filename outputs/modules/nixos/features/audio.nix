{
  services = {
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;

      wireplumber = {
        enable = true;

        extraConfig.bluetoothEnhancements = {
          "monitor.bluez.properties" = {
            "bluez5.roles" = [
              "a2dp_sink"
              "a2dp_source"
              "ldac"
            ];
            "bluez5.codecs" = ["ldac"];
            "bluez5.a2dp.ldac.quality" = "mq";
          };
        };
      };
    };

    blueman.enable = false;
  };

  hardware = {
    bluetooth = {
      enable = true;
      settings.General.Experimental = false;
    };
  };
}
