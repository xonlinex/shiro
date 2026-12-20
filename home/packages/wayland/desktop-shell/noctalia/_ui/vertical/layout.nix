{ vars, ... }:

{
  bar = {
    order = [
      "default"
      "bar-bottom"
      "bar-top"
      "bar-right"
    ];

    bar-top = {
      enabled = true;
      background_opacity = vars.opacity;
      start = [ ];
      center = [ ];
      end = [ ];
      margin_ends = 0;
      position = "top";
      radius = vars.rounding;
      radius_top_left = 0;
      radius_top_right = 0;
      thickness = 12;
      shadow = vars.shadow-status;
      dead_zone.actions = {
        scroll_down = "exec umbriel msg window-focus-right";
        scroll_up = "exec umbriel msg window-focus-left";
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
        scroll_down = "exec umbriel msg workspace-next";
        scroll_up = "exec umbriel msg workspace-previous";
      };
    };

    bar-bottom = {
      background_opacity = vars.opacity;
      center = [ ];
      enabled = true;
      end = [ ];
      margin_ends = 0;
      position = "bottom";
      radius = vars.rounding;
      radius_bottom_left = 0;
      radius_bottom_right = 0;
      start = [ ];
      thickness = 12;
      shadow = vars.shadow-status;
      dead_zone.actions = {
        left = "dock-toggle";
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
      position = "left";
      radius = vars.rounding;
      radius_top_left = 0;
      radius_bottom_left = 0;
      shadow = vars.shadow-status;
      widget_spacing = 5.0;
      start = [
        "control-center"
        "workspaces"
        "taskbar"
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
        left = "exec umbriel msg window-focus-left";
        scroll_down = "exec umbriel msg workspace-next";
        scroll_up = "exec umbriel msg workspace-previous";
      };
    };
  };
  widget = {
    cpu = {
      stat = "cpu_usage";
      visualization = "graph"; # graph, none
      show_value = false;
    };
    ram = {
      visualization = "graph";
      show_value = false;
    };
    sysmon = {
      stat = "disk_used";
      visualization = "graph";
      show_value = false;
    };
    media = {
      scale = 1.5;
      capsule_padding = 4;
    };
  };

  shell = {
    panel = {
      launcher_placement = "floating";
      launcher_position = "center";
      session_placement = "floating"; # floating, attached
      session_position = "top_center";
      wallpaper_placement = "floating";
      wallpaper_position = "bottom_center";
    };
  };
}
