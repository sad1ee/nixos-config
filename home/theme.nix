{pkgs, ...}: {
  xdg.enable = true;
  xdg.configFile."oh-my-posh/config.toml".source = ./config/omp_config.toml;
  xdg.configFile."noctalia/config.toml".source = ./config/noctalia-config.toml;

  home.pointerCursor = {
    enable = true;
    name = "BreezeX-RosePine-Linux";
    package = pkgs.rose-pine-cursor;
    size = 32;
    gtk.enable = true;
    x11.enable = true;
  };

  gtk = {
    enable = true;

    gtk2.enable = true;
    gtk3.enable = true;
    gtk4.enable = false;
    theme.name = "adw-gtk3-dark";

    # gtk.font.name = "";
    # gtk.font.size = "";

    cursorTheme.name = "BreezeX-RosePine-Linux";
    cursorTheme.size = 32;

    iconTheme = {
      name = "Papirus";
      package = pkgs.papirus-icon-theme;
    };
  };
  qt = {
    enable = true;
    platformTheme.name = "qtct";
    # qt.style.name = "";
    # kvantum.settings = {
    #   General = {
    #     theme = "KvAdapta";
    #   };
    # };
  };

  fonts.fontconfig = {
    enable = true;
    hinting = "slight";
    antialiasing = true;
    # defaultFonts.serif = ["Fraunces"];
    defaultFonts.sansSerif = ["ComicShannsMono Nerd Font"];
    defaultFonts.monospace = ["ComicShannsMono Nerd Font Mono"];
    # defaultFonts.emoji = [""];
  };

  home.packages = with pkgs; [
    fraunces
    papirus-icon-theme
    rose-pine-cursor
    kdePackages.qt6ct
    nwg-look
    adw-gtk3
  ];
}
