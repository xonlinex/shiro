{ config, ... }:

{
  _module.args.vars = {
    layout = "horizontal"; # horizontal | vertical
    username = config.home.username;
    home-path = config.home.homeDirectory;
    profile-directory = config.home.profileDirectory;
    config-path = config.xdg.configHome;
    rounding = 16;
    opacity = 0.9;
    capsule-opacity = 0.1;
    shadow-status = false;

    # Fonts
    desktop-font = "Inter Display ExtraBold";

    # Umbriel outputs
    monitor = "HDMI-A-2";

    # Path image profile
    pfp = "${config.home.homeDirectory}/Pictures/furina-rounded.png";
  };
}
