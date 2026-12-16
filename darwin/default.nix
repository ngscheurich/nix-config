{ pkgs, ... }:
{
  imports = [
    ./defaults.nix
    ./homebrew.nix
  ];

  system.stateVersion = 7;
  system.primaryUser = "nscheurich";
  users.users.nscheurich.home = "/Users/nscheurich";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [ vim git ];

  programs = {
    _1password.enable = true;
    _1password-gui.enable = true;
    git.enable = true;
    zsh.enable = true;
  };

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
}
