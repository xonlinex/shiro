{ vars, ... }:

{
  bar = {
    order = [
      "default"
      "bar-bottom"
      "bar-right"
      "bar-left"
    ];
    bar-bottom = {
      background_opacity = vars.opacity;
      center = [ ];
      enabled = true;
      end = [ ];
      margin_ends = 0;
      position = "bottom";
      radius_bottom_left = 0;
      radius_bottom_right = 0;
      start = [ ];
      thickness = 12;
      shadow = vars.shadow-status;
      dead_zone.actions = {
        left = "dock-toggle";
        right = "none";
      };
    };

    bar-left = {
      background_opacity = vars.opacity;
      center = [ ];
      enabled = true;
      end = [ ];
      margin_ends = 0;
      position = "left";
      radius_bottom_left = 0;
      radius_top_left = 0;
      start = [ ];
      thickness = 12;
      shadow = vars.shadow-status;
      dead_zone.actions = {
        left = "exec umbriel msg window-focus-left";
        right = "none";
        scroll_down = "exec umbriel msg workspace-next";
        scroll_up = "exec umbriel msg workspace-previous";
      };
    };

    bar-right = {
      background_opacity = vars.opacity;
      center = [ ];
      enabled = true;
      end = [ ];
      margin_ends = 0;
      position = "right";
      radius_bottom_right = 0;
      radius_top_right = 0;
      start = [ ];
      thickness = 12;
      shadow = vars.shadow-status;
      dead_zone.actions = {
        left = "exec umbriel msg window-focus-right";
        right = "none";
        scroll_down = "exec umbriel msg workspace-next";
        scroll_up = "exec umbriel msg workspace-previous";
      };
    };

    default = {
      font_family = "SF Pro Display";
      font_weight = 400;
      background_opacity = vars.opacity;
      capsule = true;
      capsule_fill = "primary";
      capsule_opacity = vars.capsule-opacity;
      capsule_padding = 10.0;
      capsule_radius = vars.rounding;
      capsule_thickness = 0.7;
      thickness = 50;
      margin_edge = 0;
      margin_ends = 0;
      padding = 15.0;
      position = "top";
      radius = vars.rounding;
      radius_top_left = 0;
      radius_top_right = 0;
      shadow = vars.shadow-status;
      widget_spacing = 5.0;
      start = [
        "launcher"
        "workspaces"
        "taskbar"
        "active_window"
      ];
      center = [ "clock" ];
      # center = [ "clock" "group:g2" ];
      end = [
        "media"
        "tray"
        "keyboard_layout"
        "privacy"
        "group:g1"
        "volume"
        "notifications"
        "control-center"
      ];
      capsule_group = [
        {
          id = "g1";
          enabled = true;
          fill = "primary";
          members = [
            "cpu"
            "ram"
            "sysmon"
          ];
          opacity = vars.capsule-opacity;
          padding = 12.0;
          radius = vars.rounding;
        }
        {
          id = "g2";
          enabled = true;
          fill = "primary";
          members = [
            "audio_visualizer"
            "media"
            "audio_visualizer"
          ];
          opacity = vars.capsule-opacity;
          padding = 7.0;
          radius = vars.rounding;
        }
      ];
      dead_zone.actions = {
        right = "none";
        scroll_down = "exec umbriel msg window-focus-right";
        scroll_up = "exec umbriel msg window-focus-left";
      };
    };
  };

  widget = {
    launcher = {
      color = "primary";
      glyph = "rocket";
      custom_image = vars.nix-logo;
      custom_image_colorize = true;
      scale = 1.5;
      capsule_padding = 5;
    };
    active_window = {
      display = "text_only";
      max_length = 300;
      min_length = 0;
    };
    cpu = {
      stat = "cpu_usage";
      visualization = "none"; # graph, none
      show_value = true;
    };
    ram = {
      visualization = "none";
      show_value = true;
    };
    sysmon = {
      stat = "disk_used";
      visualization = "none";
      show_value = true;
    };
  };

  shell = {
    panel = {
      session_placement = "attached"; # floating, attached
      wallpaper_placement = "attached";
      wallpaper_position = "top_center";
    };
  };
}
