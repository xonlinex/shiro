{ inputs, ... }:

{
  imports = [ inputs.lig.homeModules.default ];

  programs.lig = {
    enable = true;

    settings = {
      ui = {
        theme = "terminal"; # usa la paleta de tu terminal (Ghostty/Noctalia)
        border = "rounded";
        icons = "nerd";
        height = 8;
      };
      behavior = {
        # Para comandos sin spec, pregunta primero al Tab de fish
        completers = [ "shell" ];
      };
    };
  };
}
