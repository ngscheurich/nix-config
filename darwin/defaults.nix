{ config, ... }:
let
  home = "/Users/${config.system.primaryUser}";
  nixApps = "${home}/Applications/Home Manager Apps";
in
{
  system.defaults.dock = {
    autohide = true;
    mineffect = "scale";
    tilesize = 48;
    persistent-apps = [
      { app = "/Applications/1Password.app"; }
      { app = "/System/Applications/App Store.app"; }
      { app = "/Applications/Figma.app"; }
      { app = "/System/Applications/Messages.app"; }
      { app = "/Applications/Microsoft Outlook.app"; }
      { app = "/Applications/Microsoft Teams.app"; }
      { app = "/System/Applications/Music.app"; }
      { app = "/System/Applications/Notes.app"; }
      { app = "${nixApps}/Obsidian.app"; }
      { app = "/System/Applications/Reminders.app"; }
      { app = "/Applications/Rex.app"; }
      { app = "/Applications/Slack.app"; }
      { app = "/System/Applications/System Settings.app"; }
      { app = "${nixApps}/Zed.app"; }
      { app = "/Applications/Zen.app"; }
    ];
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
