{ inputs, config, ... }:
{
  imports = [ inputs.sonora.homeManagerModules.default ];

  programs.sonora = {
    enable = true;
    settings = {
      general = {
        font = "SF Pro Display";
        close_to_tray = false;
        tray_icon = false;
      };

      library = {
        folders = [ "${config.home.homeDirectory}/Music" ];
      };

      window = {
        transparent = false;
        transparency = 0.1;
      };

      player_bar = {
        island = "fits";
      };

      visualizer = {
        style = "wave";
        screens = {
          cover = true;
          lyrics = true;
          queue = true;
        };
      };

      appearance = {
        theme = "noctalia";
        adaptive_theme = false;
        ambient = true;
        rounding = "subtle";
      };

      discord = {
        presence = true;
      };
    };
  };
}
