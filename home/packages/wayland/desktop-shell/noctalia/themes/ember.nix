{ ... }:

{
  programs.noctalia.customPalettes.ember = {
    version = 2;
    base = "Ember";
    dark = {
      primary = "#e08060";
      on_primary = "#1c1b19";
      secondary = "#c09058";
      on_secondary = "#1c1b19";
      tertiary = "#8a9868";
      on_tertiary = "#1c1b19";
      error = "#b07878";
      on_error = "#1c1b19";
      surface = "#1c1b19";
      on_surface = "#d8d0c0";
      surface_container = "#242320";
      on_surface_variant = "#a39c8e";
      outline_variant = "#4a4740";
      hover = "#2e2c28";
      on_hover = "#d8d0c0";
      terminal = {
        background = "#1c1b19";
        foreground = "#d8d0c0";
        cursor = "#e08060";
        cursor_text = "#1c1b19";
        selection_bg = "#383530";
        selection_fg = "#d8d0c0";
        normal = {
          black = "#242320";
          red = "#b07878";
          green = "#8a9868";
          yellow = "#c8b468";
          blue = "#7890a0";
          magenta = "#988090";
          cyan = "#80a090";
          white = "#a39c8e";
        };
        bright = {
          black = "#6e695f";
          red = "#e08060";
          green = "#99a876";
          yellow = "#d8c476";
          blue = "#88a0b0";
          magenta = "#a890a0";
          cyan = "#90b0a0";
          white = "#d8d0c0";
        };
      };
    };
    light = {
      primary = "#b84c30";
      on_primary = "#e6dac4";
      secondary = "#7a6820";
      on_secondary = "#e6dac4";
      tertiary = "#4a6830";
      on_tertiary = "#e6dac4";
      error = "#905050";
      on_error = "#e6dac4";
      surface = "#e6dac4";
      on_surface = "#282418";
      surface_container = "#dcd0b8";
      on_surface_variant = "#5c5442";
      outline_variant = "#b5a992";
      hover = "#d4c7ae";
      on_hover = "#282418";
      terminal = {
        background = "#e6dac4";
        foreground = "#282418";
        cursor = "#b84c30";
        cursor_text = "#e6dac4";
        selection_bg = "#cfc2a8";
        selection_fg = "#282418";
        normal = {
          black = "#282418";
          red = "#905050";
          green = "#4a6830";
          yellow = "#7a6820";
          blue = "#3a6080";
          magenta = "#706070";
          cyan = "#386858";
          white = "#d4c7ae";
        };
        bright = {
          black = "#6e6550";
          red = "#b84c30";
          green = "#58783c";
          yellow = "#946030";
          blue = "#487090";
          magenta = "#827082";
          cyan = "#467866";
          white = "#1c1910";
        };
      };
    };
  };
}
