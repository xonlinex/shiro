{ vars, ... }:

{
  desktop_widgets = {
    enabled = true;
    schema_version = 2;
    widget_order = [
      "desktop-widget-0000000000000005"
      "desktop-widget-0000000000000001"
      "desktop-widget-0000000000000002"
      "desktop-widget-0000000000000003"
      "desktop-widget-0000000000000004"
    ];

    widget = {
      "desktop-widget-0000000000000001" = {
        box_height = 100.0;
        box_width = 100.0;
        cx = 2340.0;
        cy = 85.0;
        output = vars.monitor;
        placement_height = 1440.0;
        placement_width = 2560.0;
        type = "clock";

        settings = {
          background = false;
          color = "primary";
          font_family = vars.desktop-font;
          format = "{:%H}";
          shadow = false;
        };
      };

      "desktop-widget-0000000000000002" = {
        box_height = 100.0;
        box_width = 100.0;
        cx = 2340.0;
        cy = 155.0;
        output = vars.monitor;
        placement_height = 1440.0;
        placement_width = 2560.0;
        type = "clock";

        settings = {
          background = false;
          color = "on_surface";
          font_family = vars.desktop-font;
          format = "{:%M}";
          shadow = false;
        };
      };

      "desktop-widget-0000000000000003" = {
        box_height = 20.0;
        box_width = 120.0;
        cx = 2425.0;
        cy = 110.0;
        output = vars.monitor;
        placement_height = 1440.0;
        placement_width = 2560.0;
        type = "clock";

        settings = {
          background = false;
          color = "on_surface";
          font_family = "Inter";
          format = "{:%A}";
          shadow = false;
        };
      };

      "desktop-widget-0000000000000004" = {
        box_height = 20.0;
        box_width = 120.0;
        cx = 2450.0;
        cy = 131.0;
        output = vars.monitor;
        placement_height = 1440.0;
        placement_width = 2560.0;
        type = "clock";

        settings = {
          background = false;
          color = "on_secondary_container";
          font_family = "Inter";
          format = "{:%d %B}";
          shadow = false;
        };
      };

      "desktop-widget-0000000000000005" = {
        box_height = 180.0;
        box_width = 260.0;
        cx = 2400.0;
        cy = 120.0;
        output = vars.monitor;
        placement_height = 1440.0;
        placement_width = 2560.0;
        rotation = 0.0;
        type = "label";

        settings = {
          background_opacity = 0.4;
          background_radius = 5;
          title = "";
        };
      };
    };
  };
}
