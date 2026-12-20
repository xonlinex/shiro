{ vars, ... }:

{
  programs.noctalia.settings.desktop_widgets = {
    enabled = true;
    schema_version = 2;
    widget_order = [
      "desktop-widget-0000000000000001"
      "desktop-widget-0000000000000002"
      "desktop-widget-0000000000000003"
      "desktop-widget-0000000000000004"
    ];

    widget = {
      "desktop-widget-0000000000000001" = {
        box_height = 100.0;
        box_width = 100.0;
        cx = 80.0;
        cy = 120.0;
        output = vars.monitor;
        placement_height = 1440.0;
        placement_width = 2560.0;
        type = "clock";

        settings = {
          background = false;
          color = "secondary";
          font_family = vars.desktop-font;
          format = "{:%H}";
          shadow = false;
        };
      };

      "desktop-widget-0000000000000002" = {
        box_height = 100.0;
        box_width = 100.0;
        cx = 80.0;
        cy = 200.0;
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
        cx = 180.0;
        cy = 150.0;
        output = vars.monitor;
        placement_height = 1440.0;
        placement_width = 2560.0;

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
        cx = 195.0;
        cy = 175.0;
        output = vars.monitor;
        placement_height = 1440.0;
        placement_width = 2560.0;
        type = "clock";

        settings = {
          background = false;
          color = "outline_variant";
          font_family = "Inter";
          format = "{:%d %B}";
          shadow = false;
        };
      };
    };
  };
}
