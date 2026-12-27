{
  config,
  lib,
  pkgs,
  ...
}:
let
  noctaliaDir = "${config.xdg.configHome}/noctalia";
  defaultDarkWallpaper = "${noctaliaDir}/shiro/images/wall.png";
  defaultLightWallpaper = "${noctaliaDir}/shiro/images/wall.png";

  iconsDark = "MacOS-Like-Dark";
  iconsLight = "MacOS-Like-Light";

  onThemeModeChanged = pkgs.writeShellApplication {
    name = "on-theme-mode-changed";
    runtimeInputs = [
      pkgs.glib
      pkgs.coreutils
    ];
    text = ''
      state_dir="${noctaliaDir}"

      # Theme mode: hook variable first, direct query as a fallback
      mode="''${NOCTALIA_THEME_MODE:-}"
      if [ -z "$mode" ]; then
        mode=$(noctalia msg theme-mode-get 2>/dev/null || true)
      fi

      if [ "$mode" = "light" ]; then
        wallpaper_file="$state_dir/light-wallpaper"
        icons="${iconsLight}"
        color_scheme="default"
      else
        wallpaper_file="$state_dir/dark-wallpaper"
        icons="${iconsDark}"
        color_scheme="prefer-dark"
      fi

      # Wallpaper: skip if the state file is missing or empty
      wallpaper=$(cat "$wallpaper_file" 2>/dev/null || true)
      if [ -n "$wallpaper" ]; then
        noctalia msg wallpaper-set "$wallpaper"
      fi

      # Icon theme: only switch if the theme actually exists
      if [ -d "$HOME/.local/share/icons/$icons" ]; then
        gsettings set org.gnome.desktop.interface icon-theme "$icons"
      fi

      # Optional: let GTK/libadwaita apps follow the mode too
      gsettings set org.gnome.desktop.interface color-scheme "$color_scheme"
    '';
  };
in
{
  # Create the dark/light wallpaper state files on first activation, if missing
  home.activation.initNoctaliaWallpaperFiles = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p "${noctaliaDir}"
    [ -e "${noctaliaDir}/dark-wallpaper" ]  || printf '%s\n' "${defaultDarkWallpaper}"  > "${noctaliaDir}/dark-wallpaper"
    [ -e "${noctaliaDir}/light-wallpaper" ] || printf '%s\n' "${defaultLightWallpaper}" > "${noctaliaDir}/light-wallpaper"
  '';

  # The hook path stays the same; it now points to the checked script in the store
  home.file.".config/noctalia/shiro/hooks/on-theme-mode-changed.sh".source =
    lib.getExe onThemeModeChanged;
}
