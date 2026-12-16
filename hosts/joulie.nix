{
  networking.hostName = "joulie";
  nixpkgs.hostPlatform = "aarch64-darwin";
  home-manager.users.nscheurich = { pkgs, ... }: {
    imports = [../home];

    home.packages = with pkgs; [
      cmake
      coreutils
      exiftool
      fwup
      gtk3
      jdk17
      pkg-config
      (postgresql_17.withPackages (p: [ p.timescaledb ]))
      squashfsTools
      xz
    ];
  };
}
