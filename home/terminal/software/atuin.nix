{
  programs.atuin = {
    enable = true;
    enableFishIntegration = true;
    flags = [ "--disable-up-arrow" ];

    settings = {
      style = "compact"; # "full" muestra más columnas; "compact" queda más limpio en un popup
      inline_height = 15; # altura en filas; 0 = pantalla completa
      invert = true; # barra de búsqueda arriba, como fzf --layout=reverse
      show_preview = true; # vista previa del comando largo
      show_help = false; # oculta la barra de ayuda
      exit_mode = "return-original";
    };
  };
}
