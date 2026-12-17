{ pkgs, ... }:
{
  system.primaryUser = "nscheurich";

  # nix-darwin only sets the login shell of users it manages, and it matches
  # them by uid: check this one with `id -u`. With a wrong uid, activation
  # warns and leaves the account alone.
  users.knownUsers = [ "nscheurich" ];
  users.users.nscheurich = {
    uid = 501;
    home = "/Users/nscheurich";
    shell = pkgs.fish;
  };
  environment.shells = [ pkgs.fish ];

  networking.hostName = "joulie";
  nixpkgs.hostPlatform = "aarch64-darwin";

  homebrew = {
    casks = ["microsoft-office"];
  #   masApps = { "Transporter" = 1450874784; };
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
