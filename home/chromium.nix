{pkgs, ...}: {
  programs.chromium = {
    enable = true;
    package = pkgs.ungoogled-chromium;
    commandLineArgs = [
      "--load-extension=$XDG_CACHE_HOME/noctalia/ungoogled-chromium/theme"
    ];
    # extensions =     [
    #   { id = "cjpalhdlnbpafiamejdnhcphjbkeiagm"; } # ublock origin
    # ];
  };
}
