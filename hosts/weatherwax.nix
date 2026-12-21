{ pkgs, ... }:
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
  networking.applicationFirewall.enable = true;
  nixpkgs.hostPlatform = "aarch64-darwin";

  system.defaults.dock.persistent-apps = [
    { app = "/Applications/Ghostty.app"; }
    { app = "/Applications/Rex.app"; }
    { app = "/Applications/Zen.app"; }
    { app = "/Applications/Zed.app"; }
    { app = "/Applications/Obsidian.app"; }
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
    # Kept in Homebrew because its existing databases live there
    brews = [
      "libpq"
      "postgresql@18"
    ];
    casks = [
      "affinity"
      "blender"
      "discord"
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
      "Klack" = 6446206067;
      "Logic Pro" = 634148309;
      "Nitro Photo" = 1591292532;
      "Noir" = 1592917505;
      "Numbers" = 361304891;
      "Pages" = 361309726;
      "iA Writer" = 775737590;
    };
  };

  home-manager.users.nick = { pkgs, ... }: {
    imports = [../home];
  };
}
