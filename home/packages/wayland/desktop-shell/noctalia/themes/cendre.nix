{ ... }:

{
  programs.noctalia.customPalettes.cendre = {
    version = 2;
    base = "Cendre";
    dark = {
      primary = "#ea9875";
      on_primary = "#171311";
      secondary = "#fcba81";
      on_secondary = "#171311";
      tertiary = "#99af6b";
      on_tertiary = "#171311";
      error = "#d25780";
      on_error = "#171311";
      surface = "#171311";
      on_surface = "#e6d5c2";
      surface_container = "#201b19";
      on_surface_variant = "#a09384";
      outline_variant = "#5a504c";
      hover = "#362f2c";
      on_hover = "#e6d5c2";
      terminal = {
        background = "#171311";
        foreground = "#e6d5c2";
        cursor = "#ea9875";
        cursor_text = "#171311";
        selection_bg = "#2f1e17";
        selection_fg = "#e6d5c2";
        normal = {
          black = "#201b19";
          red = "#d1766e";
          green = "#99af6b";
          yellow = "#fcba81";
          blue = "#58bdff";
          magenta = "#9480ba";
          cyan = "#4e89a2";
          white = "#a09384";
        };
        bright = {
          black = "#73665b";
          red = "#d25780";
          green = "#43b16a";
          yellow = "#f4a21c";
          blue = "#8bcfff";
          magenta = "#a692cd";
          cyan = "#20c9cb";
          white = "#e6d5c2";
        };
      };
    };
    light = {
      primary = "#c86d46";
      on_primary = "#f6efe8";
      secondary = "#b87a3d";
      on_secondary = "#f6efe8";
      tertiary = "#6a8040";
      on_tertiary = "#f6efe8";
      error = "#b83b64";
      on_error = "#f6efe8";
      surface = "#f6efe8";
      on_surface = "#171311";
      surface_container = "#e6d5c2";
      on_surface_variant = "#4e4641";
      outline_variant = "#a09384";
      hover = "#dfd0bf";
      on_hover = "#171311";
      terminal = {
        background = "#f6efe8";
        foreground = "#171311";
        cursor = "#c86d46";
        cursor_text = "#f6efe8";
        selection_bg = "#dfd0bf";
        selection_fg = "#171311";
        normal = {
          black = "#171311";
          red = "#b8554d";
          green = "#6a8040";
          yellow = "#b87a3d";
          blue = "#2d7fb3";
          magenta = "#74609a";
          cyan = "#386b82";
          white = "#e6d5c2";
        };
        bright = {
          black = "#73665b";
          red = "#b83b64";
          green = "#2e8b50";
          yellow = "#c77d0a";
          blue = "#4298cf";
          magenta = "#8873b0";
          cyan = "#14989a";
          white = "#0f0c0a";
        };
      };
    };
  };
}
