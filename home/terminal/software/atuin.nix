{
  programs.atuin = {
    enable = true;
    enableFishIntegration = true;
    flags = [ "--disable-up-arrow" ];

    settings = {
      style = "full";
      inline_height = 15;
      invert = true;
      show_help = false;
      enter_accept = true;
    };
  };
}
