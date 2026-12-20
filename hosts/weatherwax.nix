{ config, pkgs, ... }:
let
  nixApps = "/Users/${config.system.primaryUser}/Applications/Home Manager Apps";
in
{
  system.primaryUser = "nick";

  # nix-darwin only sets the login shell of users it manages, and it matches
  # them by uid
  users.knownUsers = [ "nick" ];
  users.users.nick = {
    uid = 501;
    home = "/Users/nick";
    shell = pkgs.fish;
  };
  environment.shells = [ pkgs.fish ];

  networking.hostName = "weatherwax";
  nixpkgs.hostPlatform = "aarch64-darwin";

  system.defaults.dock.persistent-apps = [
    { app = "${nixApps}/Ghostty.app"; }
    { app = "/Applications/Rex.app"; }
    { app = "/Applications/Zen.app"; }
    { app = "${nixApps}/Zed.app"; }
    { app = "${nixApps}/Obsidian.app"; }
    { app = "/System/Applications/Notes.app"; }
    { app = "/Applications/Fantastical.app"; }
    { app = "/System/Applications/Messages.app"; }
    { app = "/System/Applications/Music.app"; }
    { app = "/Applications/Logic Pro.app"; }
    { app = "/Applications/Tailscale.app"; }
    { app = "/Applications/1Password.app"; }
    { app = "/System/Applications/App Store.app"; }
    { app = "/System/Applications/System Settings.app"; }
  ];

  homebrew = {
    casks = [
      "affinity"
      "blender"
      "ente-auth"
      "epic-games"
      "godot"
      "little-snitch"
      "magicavoxel"
      "obs"
      "playdate-simulator"
      "steam"
    ];
    masApps = {
      "Keynote" = 361285480;
      "Logic Pro" = 634148309;
      "Nitro Photo" = 1591292532;
      "Numbers" = 361304891;
      "Pages" = 361309726;
    };
  };

  home-manager.users.nick = { pkgs, ... }: {
    imports = [../home];
  };
}
