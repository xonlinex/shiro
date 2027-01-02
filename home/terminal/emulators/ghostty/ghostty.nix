{
  # Themes
  xdg.configFile."ghostty/themes".source = ./themes;

  programs.ghostty = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      # Font
      font-family = "Iosevka Nerd Font";
      font-size = "17";
      freetype-load-flags = "no-hinting";
      # font-style = "Medium";
      # adjust-cell-height = "20%";
      # adjust-box-thickness = "20%";
      # adjust-underline-thickness = "100%";
      # adjust-underline-position = "110%";

      # Theme & Appearance
      theme = "dark:ember, light:ember-light";
      background-opacity = "0.8";

      # Window
      window-padding-x = "20";
      window-padding-y = "20";
      window-theme = "system";
      window-decoration = "true";
      window-save-state = "never";
      window-inherit-working-directory = "false";
      resize-overlay = "never";
      confirm-close-surface = "false";

      # Behavior & Performance
      scrollbar = "system";
      scrollback-limit = "10000";
      bell-features = "audio";
      gtk-single-instance = "true";
      quit-after-last-window-closed = "false";

      # Cursor & Shaders
      cursor-style = "bar";
      cursor-style-blink = "true";
      adjust-cursor-thickness = "100%";
      # adjust-cursor-height = "40%";
      custom-shader = "${./shaders/cursor_warp.glsl}";

      # Notifications
      desktop-notifications = "true";
      notify-on-command-finish = "unfocused";
      notify-on-command-finish-action = "bell,notify";
      notify-on-command-finish-after = "30s";
    };
  };
}
