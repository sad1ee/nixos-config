{
  programs.vesktop = {
    enable = true;
    vencord.settings = {
      autoUpdate = false;
      autoUpdateNotification = false;
      enabledThemes = ["noctalia-material.theme.css"];
      plugins = {
        FakeNitro = {
          enabled = true;
        };
        MessageLogger = {
          enabled = true;
          ignoreSelf = true;
        };
      };
    };
    vencord.mutableSettings = true;
  };
}
