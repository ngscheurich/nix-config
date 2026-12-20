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
  nixpkgs.hostPlatform = "aarch64-darwin";

  homebrew = {
    casks = [
      "affinity"
      "blender"
      "epic-games"
      "godot"
      "magicavoxel"
      "obs"
      "playdate-simulator"
      "steam"
    ];
    masApps = {
      "Keynote" = 361285480;
      "Logic Pro" = 634148309;
      "Numbers" = 361304891;
      "Pages" = 361309726;
    };
  };

  home-manager.users.nick = { pkgs, ... }: {
    imports = [../home];
  };
}
