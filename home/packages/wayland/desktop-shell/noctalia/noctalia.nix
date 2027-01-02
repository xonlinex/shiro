{
  inputs,
  vars,
  lib,
  ...
}:

let
  layouts = {
    horizontal = import ./_ui/horizontal/layout.nix { inherit vars; };
    vertical = import ./_ui/vertical/layout.nix { inherit vars; };
  };
  desktopWidgets = {
    horizontal = import ./_ui/horizontal/desktop-widgets.nix { inherit vars; };
    vertical = import ./_ui/vertical/desktop-widgets.nix { inherit vars; };
  };

  commonSettings = {
    audio = {
      enable_sounds = true; # FIX: audio_visualizer conflict
    };

    control_center = {
      shortcuts = [
        { type = "wifi"; }
        { type = "bluetooth"; }
        { type = "caffeine"; }
        { type = "nightlight"; }
        { type = "dark_mode"; }
        { type = "power_profile"; }
      ];
    };

    keybinds = {
      down = [
        "Down"
        "Ctrl+n"
      ];
      up = [
        "Up"
        "Ctrl+p"
      ];
    };

    hooks = {
      wallpaper_changed = "${vars.home-path}/.config/noctalia/shiro/hooks/on_wallpaper_changed.sh";
      theme_mode_changed = "${vars.home-path}/.config/noctalia/shiro/hooks/on_theme_mode_changed.sh";
    };
    dock = {
      enabled = false;
      background_opacity = 0.7;
      inactive_opacity = 1.0;
      inactive_scale = 1.0;
      item_spacing = 5;
      launcher_custom_image = vars.nix-logo;
      launcher_custom_image_colorize = true;
      launcher_position = "start";
      magnification_scale = 1.5;
      margin_edge = 10;
      radius = 10;
      show_dots = true;
      shadow = vars.shadow-status;
    };

    location = {
      auto_locate = true;
    };

    nightlight = {
      enabled = true;
    };

    notification = {
      background_opacity = vars.opacity;
      max_visible = 3;
      width = 320;
      offset_y = 20;
      offset_x = 20;
      position = "top_right";
    };

    osd = {
      background_opacity = vars.opacity;
      offset_x = 20;
      offset_y = 20;
      # orientation = "vertical";
      position = "bottom_center";
      position_vertical = "center_right";
    };

    shell = {
      # Noctalia-Greeter
      greeter_sync = {
        auto_sync = true;
      };

      app_icon_color = "secondary";
      avatar_path = vars.pfp;
      corner_radius_scale = 0.5;
      font_family = "SF Pro Display";
      password_style = "random";
      show_close_buttons = true;

      launcher = {
        auto_paste = "off";
        default_view = "all";
      };

      panel = {
        control_center_placement = "attached";
        control_center_position = "auto";
        wallpaper_placement = "floating";
        wallpaper_position = "top_center";
        launcher_placement = "floating";
        launcher_position = "center";
        session_position = "top_center";
        open_near_click_control_center = true;
        shadow = vars.shadow-status;
        transparency_mode = "glass"; # glass, solid, soft
      };
      screen_corners = {
        enabled = true;
        size = vars.rounding;
      };
      screenshot = {
        directory = "${vars.home-path}/Pictures/Screenshots";
      };
      shadow = {
        direction = "center";
      };
    };

    theme = {
      mode = "dark";
      source = "custom"; # custom, wallpaper, community
      # community_palette = "Rose Pine Alt";
      wallpaper_scheme = "m3-content";
      custom_palette = "ember";
      templates = {
        builtin_ids = [
          "gtk3"
          "gtk4"
          "qt"
          "umbriel"
          "luciole"
        ];
        community_ids = [
          "discord"
          "vicinae"
          "zen-browser"
          "sonora"
        ];
      };
    };

    wallpaper = {
      default.path = vars.wall;
      directory = "${vars.home-path}/Pictures/Wallpapers";
      transition = [
        "disc"
        "honeycomb"
        "stripes"
      ];
      transition_on_startup = true;
    };

    window_switcher = {
      style = "carousel";
    };

    widget = {
      clock = {
        capsule = true;
        format = "{:%I:%M %p} - {:%a %d %b}";
      };
      control-center = {
        capsule = true;
        capsule_padding = 2;
        capsule_fill = "primary";
        capsule_radius = vars.rounding / 2;
        custom_image = vars.pfp-rounded;
        scale = 1.8;
      };
      media = {
        circular_album_art = true;
        hide_when_no_media = true;
        rotate_album_art = true;
        actions = {
          scroll_up = "media previous";
          scroll_down = "media next";
        };
      };
      privacy = {
        hide_inactive = true;
      };
      taskbar = {
        inactive_opacity = 0.7;
        only_active_workspace = true;
        show_active_indicator = true;
        scale = 1.0;
      };
      workspaces = {
        active_pill_size = 3.0;
        capsule = true;
        capsule_padding = 12;
        occupied_color = "primary";
        empty_color = "secondary";
        pill_scale = 0.6;
        show_labels = false;
        style = "regular"; # regular, minimal
      };
    };
  };
in
{
  imports = [
    inputs.noctalia.homeModules.default
    # custom theme
    ./themes/ember.nix
  ];

  # Copy assets/ del repo a $HOME/.config/noctalia/shiro/
  xdg.configFile."noctalia/shiro/images".source = ../../../../../assets;

  programs.noctalia = {
    enable = true;
    settings = lib.foldl' lib.recursiveUpdate commonSettings [
      layouts.${vars.layout}
      desktopWidgets.${vars.layout}
    ];
  };
}
