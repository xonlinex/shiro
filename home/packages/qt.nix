{ config, pkgs, ... }:
{
  qt = {
    enable = true;
    platformTheme.name = "qtct";
  };

  home.packages = [ pkgs.qt6Packages.qt6ct ];

  xdg.configFile."qt6ct/qt6ct.conf".text = ''
    [Appearance]
    color_scheme_path=${config.home.homeDirectory}/.config/qt6ct/colors/noctalia.conf
    custom_palette=true
    style=Fusion

    [Fonts]
    fixed="Monospace,11,-1,5,50,0,0,0,0,0"
    general="SF Pro Display,11,-1,5,50,0,0,0,0,0"
  '';
}
