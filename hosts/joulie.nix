{ config, pkgs, ... }:
let
  nixApps = "/Users/${config.system.primaryUser}/Applications/Home Manager Apps";
in
{
  system.primaryUser = "nscheurich";

  # nix-darwin only sets the login shell of users it manages,
  # and it matches them by uid
  users.knownUsers = [ "nscheurich" ];
  users.users.nscheurich = {
    uid = 501;
    home = "/Users/nscheurich";
    shell = pkgs.fish;
  };
  environment.shells = [ pkgs.fish ];

  networking.hostName = "joulie";
  nixpkgs.hostPlatform = "aarch64-darwin";

  system.defaults.dock.persistent-apps = [
    { app = "${nixApps}/Ghostty.app"; }
    { app = "/Applications/Rex.app"; }
    { app = "/Applications/Zen.app"; }
    { app = "${nixApps}/Zed.app"; }
    { app = "${nixApps}/Obsidian.app"; }
    { app = "/System/Applications/Notes.app"; }
    { app = "/Applications/Slack.app"; }
    { app = "/Applications/Microsoft Teams.app"; }
    { app = "/Applications/Microsoft Outlook.app"; }
    { app = "/Applications/Fantastical.app"; }
    { app = "/System/Applications/Music.app"; }
    { app = "/Applications/Tailscale.app"; }
    { app = "/Applications/1Password.app"; }
    { app = "/System/Applications/App Store.app"; }
    { app = "/System/Applications/System Settings.app"; }
  ];

  homebrew = {
    casks = ["microsoft-office"];
    masApps = { "Transporter" = 1450874784; };
  };

  home-manager.users.nscheurich = { pkgs, ... }: {
    imports = [../home];

    home.packages = with pkgs; [
      cmake
      coreutils
      exiftool
      fwup
      jdk17
      pkg-config
      (postgresql_17.withPackages (p: [ p.timescaledb ]))
      squashfsTools
      xz
    ];
  };
}
