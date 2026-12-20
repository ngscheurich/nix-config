{ config, ... }:
let
  home = "/Users/${config.system.primaryUser}";
in
{
  system.defaults.dock = {
    autohide = true;
    mineffect = "scale";
    tilesize = 48;
    persistent-others = [
      { folder = "${home}/Downloads"; }
      { folder = "${home}/Documents"; }
    ];
  };

  system.defaults.finder = {
    AppleShowAllExtensions = true;
    AppleShowAllFiles = true;
    FXEnableExtensionChangeWarning = false;
    FXPreferredViewStyle = "clmv";
  };

  system.defaults.NSGlobalDomain = {
    AppleKeyboardUIMode = 2;
    InitialKeyRepeat = 15;
    KeyRepeat = 2;
  };

  system.defaults.".GlobalPreferences"."com.apple.mouse.scaling" = 2.5;
}
