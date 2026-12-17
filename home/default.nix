{
  imports = [
    ./packages.nix
    ./environment.nix
    ./fish.nix
    ./starship.nix
    ./git.nix
    ./programs.nix
  ];

  home.stateVersion = "26.11";
}
