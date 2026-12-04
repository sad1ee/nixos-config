{
  xdg.enable = true;
  xdg.configFile."niri" = {
    source = ./config/niri;
    recursive = true;
  };

  wayland.windowManager.niri = {
    enable = true;
    systemd.enable = true;
  };
}
