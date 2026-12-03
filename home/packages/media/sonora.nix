{ inputs, config, ... }:
{
  imports = [ inputs.sonora.homeManagerModules.default ];

  programs.sonora = {
    enable = true;
    settings = {
      font = "SF Pro Display";
      close_to_tray = false;
      tray_icon = false;
      local_folders = [ "${config.home.homeDirectory}/Music" ];

      appearance = {
        theme = "noctalia";
        adaptive_theme = false;
        ambient = true;
        player_bar_island = "fits";
        rounding = "subtle";
        visualizer_style = "wave";
        transparent = false;
        transparency = 0.1;
        visualizer_screens = {
          cover = true;
          lyrics = true;
          queue = true;
        };
      };
    };
  };
}
