{
  imports = [
    ./packages.nix
    ./shell.nix
    ./starship.nix
    ./git.nix
    ./apps.nix
  ];

  home.stateVersion = "26.11";
}
