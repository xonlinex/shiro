{ pkgs, ... }:
{
  home.packages = with pkgs; [
    bibata-cursors
    apple-cursor
    gsettings-desktop-schemas
    glib
    xdg-user-dirs
    adw-gtk3
    unrar
  ];

  home.file = {
    "dev/.keep".text = "";
    "repos/.keep".text = "";
  };

  gtk = {
    enable = true;

    font = {
      name = "SF Pro Display";
      size = 12;
    };
    iconTheme = {
      name = "Colloid";
      package = pkgs.colloid-icon-theme;
    };
  };
}
