{
  system.primaryUser = "nscheurich";
  users.users.nscheurich.home = "/Users/nscheurich";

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
