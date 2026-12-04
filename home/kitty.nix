{pkgs, ...}: {
  programs.kitty = {
    enable = true;
    keybindings = {
      "ctrl+plus" = "change_font_size all +2.0";
      "ctrl+minus" = "change_font_size all -2.0";
      "ctrl+0" = "change_font_size all 0";
      "ctrl+shift+plus" = "set_background_opacity +0.25";
      "ctrl+shift+minus" = "set_background_opacity -0.25";
      "ctrl+shift+0" = "set_background_opacity 1.0";
      "ctrl+shift+c" = "copy_to_clipboard";
      "ctrl+shift+v" = "paste_from_clipboard";
    };
    font.name = "ComicShannsMono Nerd Font Mono";
    # font.name = "DaddyTimeMono Nerd Font Mono";
    # font.name = "Caskaydia Mono NFM";
    font.size = 16.0;
    settings = {
      clear_all_shortcuts = "yes";

      dynamic_background_opacity = "yes";
      background_opacity = 0.5;
      window_padding_width = 2;
      window_margin_width = 2;

      scrollback_lines = 3000;
      copy_on_select = "yes";
      strip_trailing_spaces = "smart";

      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";

      cursor_blink_interval = 0;
      cursor_trail = 3;
      cursor_shape = "block";
      cursor_stop_blinking_after = 0;
      shell_integration = "no-cursor";

      confirm_os_window_close = 0;
      enable_audio_bell = "no";
      mouse_hide_wait = -1;

      hide_window_decorations = "yes";
    };
    extraConfig = "include themes/noctalia.conf";
  };

  home.packages = with pkgs; [
    nerd-fonts.caskaydia-mono
    nerd-fonts.daddy-time-mono
    nerd-fonts.comic-shanns-mono
  ];
}
