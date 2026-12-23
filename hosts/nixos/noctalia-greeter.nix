{ inputs, pkgs, ... }:

{
  imports = [
    inputs.noctalia-greeter.nixosModules.default
  ];

  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordless-sync-users = [ "xonlinex" ];

    settings = {
      appearance = {
        hide_logo = true;
        wallpaper = {
          blur = 0.20;
          tint = 0.30;
          fill_mode = "crop";
        };
      };

      clock = {
        enabled = true;
        position = "above-panel";
        time_format = "%-I:%M";
        date_format = "%A, %-d de %B";
        time_font_size = 76;
        date_font_size = 18;
      };
    };
  };

  services.accounts-daemon.enable = true;
}
