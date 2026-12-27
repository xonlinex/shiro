{ config, ... }:

{
  _module.args.vars = {
    layout = "horizontal"; # horizontal | vertical
    username = config.home.username;
    home-path = config.home.homeDirectory;
    profile-directory = config.home.profileDirectory;
    config-path = config.xdg.configHome;
    rounding = 20;
    opacity = 0.9;
    capsule-opacity = 0.1;
    shadow-status = false;

    # Fonts
    desktop-font = "Inter Display ExtraBold";

    # Umbriel outputs
    monitor = "HDMI-A-2";

    pfp = "${config.xdg.configHome}/noctalia/shiro/images/pfp.jpeg";
    pfp-rounded = "${config.xdg.configHome}/noctalia/shiro/images/pfp-rounded.png";
    nix-logo = "${config.xdg.configHome}/noctalia/shiro/images/NixOS.svg";
    wall = "${config.xdg.configHome}/noctalia/shiro/images/wall.png";
  };
}
