{ config, lib, ... }:
let
  noctaliaDir = "${config.xdg.configHome}/noctalia";
  defaultDarkWallpaper = "${noctaliaDir}/shiro/images/wall.png";
  defaultLightWallpaper = "${noctaliaDir}/shiro/images/wall.png";
in
{
  home.activation.initNoctaliaWallpaperFiles = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p "${noctaliaDir}"
    [ -e "${noctaliaDir}/dark-wallpaper" ]  || printf '%s\n' "${defaultDarkWallpaper}"  > "${noctaliaDir}/dark-wallpaper"
    [ -e "${noctaliaDir}/light-wallpaper" ] || printf '%s\n' "${defaultLightWallpaper}" > "${noctaliaDir}/light-wallpaper"
  '';

  home.file.".config/noctalia/shiro/hooks/on_theme_mode_changed.sh" = {
    executable = true;
    text = ''
      #!/usr/bin/env bash

      NOCTALIA_CONFIG="$HOME/.config/noctalia/"

      CURRENT_MODE=$(noctalia msg theme-mode-get 2>/dev/null)

      if [ "$CURRENT_MODE" = "light" ]; then
        WALLPAPER=$(cat "$NOCTALIA_CONFIG/light-wallpaper")
        noctalia msg wallpaper-set "$WALLPAPER"
      else
        WALLPAPER=$(cat "$NOCTALIA_CONFIG/dark-wallpaper")
        noctalia msg wallpaper-set "$WALLPAPER"
      fi
    '';
  };
}
