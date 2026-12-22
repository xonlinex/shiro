{
  # Link local themes to ~/.config/ghostty/themes
  xdg.configFile."ghostty/themes".source = ./themes;

  programs.ghostty = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      font-family = "ZedMono NF";
      # font-style = "Medium";
      # adjust-cell-height = "20%";
      # adjust-cursor-height = "20%";
      font-size = "17";

      # Window
      window-padding-x = "20";
      window-padding-y = "20";
      background-opacity = "0.9";

      # UI
      # theme = "dark:Kanso Zen,light:Kanso Pearl";
      # theme = "dark:Kanagawa Dragon,light:Kanagawa Lotus";
      # theme = "dark:Catppuccin Mocha,light:Catppuccin Latte";
      # theme = "dark:tokyonight-night, light:TokyoNight Day";
      # theme = "dark:Gruvbox Dark, light:Gruvbox Light";
      # theme = "dark:Rose Pine,light:Rose Pine Dawn";
      # theme = "dark:evergarden-winter, light:evergarden-summer";
      # theme = "Jellybeans";
      # theme = "dark:sora, light:TokyoNight Day";
      theme = "dark:tokyonight-night, light:TokyoNight Day";
      # theme = "luna";
      # theme = "cendre";
      # theme = "dark:ember, light:ember-light";

      # UI
      window-save-state = "never";
      window-theme = "system";
      window-decoration = "true";
      scrollbar = "system";
      scrollback-limit = "10000";
      confirm-close-surface = "false";

      # Notifications
      desktop-notifications = "true";
      notify-on-command-finish = "unfocused";
      notify-on-command-finish-action = "bell,notify";
      notify-on-command-finish-after = "30s";

      # Cursor
      cursor-style = "bar";
      cursor-style-blink = "true";

      # Shaders
      custom-shader = "${./shaders/cursor_warp.glsl}";

      # resize-overlay = "never";
      # bell-features = "audio";
      # window-inherit-working-directory = "true";
      # gtk-single-instance = "true";
      # quit-after-last-window-closed = "false";
      # adjust-cursor-height = "40%";
      # adjust-cursor-thickness = "100%";
      # adjust-box-thickness = "100%";
      # adjust-underline-thickness = "100%";
      # adjust-underline-position = "110%";
    };
  };
}
