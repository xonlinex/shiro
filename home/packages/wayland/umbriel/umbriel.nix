{ inputs, pkgs, ... }:
let
  umbrielPkg = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;

    settings = {
      # INCLUDES
      include = {
        files = [
          "${umbrielPkg}/share/umbriel/effects/animation/squash/effect.toml"
        ];
        optional.files = [
          "noctalia.toml"
        ];
      };

      general = {
        autostart = [ "vicinae server" ];
        mod_key = "Super";
        show_cheatsheet = false;
      };

      colors = {
        backdrop = "#000000";
        shadow = "#00000045";
        # border = {
        #   focused = "#F7DCDE39";
        #   unfocused = "#A58A8D30";
        # };
      };

      appearance = {
        prefer_no_csd = true;
        border_width = 2;
        outer_border_width = 0;
        corner_radius = 5;

        blur = {
          enabled = true;
          client_requests = false;
          optimized = false;
          passes = 3;
          noise = 0.03;
          saturation = 1.0;
        };
        shadow = {
          enabled = false;
          softness = 14;
          offset_x = 0;
          offset_y = 3;
        };
        title_bar = {
          mode = "off"; # on, off, forced
          height = 35;
          font = "SF Pro Display 11";
          title_align = "center";
          button_size = 14;
          button_position = "left";
          # button_corner_radius = 100;
        };
      };

      overview = {
        background_blur = true;
        zoom = 0.60;
      };

      # INPUT
      input = {
        keyboard = {
          layout = "us,es";
          options = "grp:win_space_toggle"; # super+space
          numlock_toggle = true;
          repeat_rate = 30;
          repeat_delay = 200;
        };
        mouse = {
          accel_profile = "flat";
          sensitivity = 0.0;
        };
        focus = {
          follows_mouse = "off"; # off | sloppy | always
          follows_mouse_max_scroll = 0.5;
          hover_raises = true;
          hover_raise_delay_ms = 0;
        };
        cursor = {
          theme = "macOS";
          size = 24;
          follows_focus = false;
          hide_when_typing = true;
          hide_timeout_ms = 5000;
        };
        drag_edge_scroll = {
          enabled = true;
          trigger_zone = 30;
          delay_ms = 100;
          max_speed = 1500.0;
        };
      };

      # KEYBINDS
      keybinds = {
        # Vicinae
        "Mod+V" = {
          action = "spawn vicinae deeplink vicinae://launch/clipboard/history";
          repeat = false;
        };
        "Mod+Slash" = {
          action = "spawn vicinae deeplink vicinae://launch/files/search";
          repeat = false;
        };

        # Applications and session
        "Mod+Return" = {
          action = "spawn ghostty";
          repeat = false;
        };
        "Mod+E" = {
          action = "spawn luciole";
          repeat = false;
        };
        "Mod+Q" = {
          action = "window-close";
          repeat = false;
        };

        # Layouts: dwindle
        "Mod+U" = "workspace-next";
        "Mod+I" = "workspace-previous";
        "Mod+WheelDown" = "workspace-next";
        "Mod+WheelUp" = "workspace-previous";
        "Mod+Shift+O" = "layout-toggle-split";

        # Layouts: scrolling
        "Mod+C" = "column-center";
        "Mod+Shift+WheelUp" = "window-focus-left";
        "Mod+Shift+WheelDown" = "window-focus-right";
        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Shift+R" = "window-cycle-primary-extent-back";
        "Mod+M" = {
          action = "window-toggle-maximize";
          repeat = false;
        };
        "Mod+W" = {
          action = "column-toggle-tabbed";
          repeat = false;
        };

        # Layouts: floating
        "Mod+S" = {
          action = "window-toggle-floating";
          repeat = false;
        };
        "Mod+Shift+C" = "window-center";
        "Mod+Shift+Space" = {
          action = "window-focus-switch-floating";
          repeat = false;
        };

        # General
        "Mod+Tab" = "workspace-focus-last";
        "Alt+Tab" = "spawn noctalia msg window-switcher hold";
        "Alt+Escape" = "spawn noctalia msg window-switcher current";

        # Focus
        "Mod+H" = "window-focus-left";
        "Mod+J" = "window-focus-down";
        "Mod+K" = "window-focus-up";
        "Mod+L" = "window-focus-right";

        # Move window
        "Mod+Shift+H" = "column-move-left";
        "Mod+Shift+J" = "window-move-down";
        "Mod+Shift+K" = "window-move-up";
        "Mod+Shift+L" = "column-move-right";
        "Mod+Shift+U" = "window-move-to-workspace-next";
        "Mod+Shift+I" = "window-move-to-workspace-previous";
        "Mod+BracketLeft" = "window-consume-or-expel-left";
        "Mod+BracketRight" = "window-consume-or-expel-right";

        # Resize window
        "Mod+Minus" = "window-modify-primary-extent -0.05";
        "Mod+Equal" = "window-modify-primary-extent 0.05";
        "Mod+Shift+Minus" = "window-modify-secondary-extent -0.05";
        "Mod+Shift+Equal" = "window-modify-secondary-extent 0.05";

        # Pinned window
        "Mod+P" = {
          action = "window-toggle-pinned";
          repeat = false;
        };

        # Fullscreen
        "Mod+F" = {
          action = "window-toggle-maximize-to-edges";
          repeat = false;
        };
        "Mod+Shift+F" = {
          action = "window-toggle-fullscreen";
          repeat = false;
        };
        "Mod+O" = {
          action = "overview-toggle";
          repeat = false;
        };

        # Zoom
        "Mod+Z" = "zoom-in";
        "Mod+Shift+Z" = "zoom-out";
        "Mod+Ctrl+Z" = "zoom-reset";

        # Workspaces
        "Mod+1" = "workspace-switch --index 1";
        "Mod+2" = "workspace-switch --index 2";
        "Mod+3" = "workspace-switch --index 3";
        "Mod+4" = "workspace-switch --index 4";
        "Mod+5" = "workspace-switch --index 5";
        "Mod+6" = "workspace-switch --index 6";
        "Mod+7" = "workspace-switch --index 7";
        "Mod+8" = "workspace-switch --index 8";
        "Mod+9" = "workspace-switch --index 9";

        "Mod+Shift+1" = "window-move-to-workspace --index 1";
        "Mod+Shift+2" = "window-move-to-workspace --index 2";
        "Mod+Shift+3" = "window-move-to-workspace --index 3";
        "Mod+Shift+4" = "window-move-to-workspace --index 4";
        "Mod+Shift+5" = "window-move-to-workspace --index 5";
        "Mod+Shift+6" = "window-move-to-workspace --index 6";
        "Mod+Shift+7" = "window-move-to-workspace --index 7";
        "Mod+Shift+8" = "window-move-to-workspace --index 8";
        "Mod+Shift+9" = "window-move-to-workspace --index 9";
      };

      # LAYOUT
      layout = {
        mode = "scrolling"; # "scrolling", "dwindle", "master", or "stacking"
        extent_presets = [
          0.333
          0.5
          0.667
        ];
        gap = 5;

        scrolling = {
          default_extent_fraction = 0.5;
        };
      };

      # HOT CORNERS
      hot_corners.top_left = {
        enabled = true;
        delay_ms = 100;
        action = "overview-open";
      };

      animation = {
        enabled = true;

        layers = {
          enabled = true;
          duration_ms = 180;
          curve = "easeout";
        };

        windows_resize = {
          enabled = true;
          curve = "spring:0.8,850";
        };

        windows_drag = {
          physics = true;
          stiffness = 75.0;
          damping = 11.0;
          coupling = 120.0;
        };
      };

      window_rule = [
        {
          blur = true;
        }
        {
          match = {
            title = ".*Picture-in-Picture.*";
          };
          title_bar = "off";
          default_floating = true;
        }
        {
          match.app_id = "dev.noctalia.UmbrielSharePicker";
          default_floating = true;
        }
        {
          match.app_id = "org.gnome.Decibels";
          default_floating = true;
        }
        {
          match = {
            app_id = "^vesktop$";
            title = "Discord";
          };
          default_maximize = true;
        }
        {
          match.app_id = "^(zen-beta|zen)$";
          blur = true;
          blur_ignore_alpha = 0.0;
        }
        {
          match = {
            app_id = "zen-beta";
            title = "^Settings$";
          };
          default_floating = true;
        }
        {
          match = {
            app_id = "zen-beta";
            title = "Little Zen$";
          };
          default_floating = true;
          default_floating_size = {
            width = 0.5;
            height = 0.7;
          };
          default_position = {
            x = 0;
            y = 0;
            anchor = "center";
          };
        }
        {
          match.is_floating = true;
          shadow = true;
        }
      ];

      layer_rule = [
        {
          match.namespace = "^vicinae$";
          # dim_behind = 0.2;
          blur = true;
          # blur_popups = true;
          blur_ignore_alpha = 0.1;
          # blur_optimized = false;
        }
      ];
    };
  };
}
