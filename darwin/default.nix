{ pkgs, ... }:
{
  imports = [
    ./defaults.nix
    ./homebrew.nix
  ];

  system.stateVersion = 7;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [ vim git ];

  programs = {
    _1password.enable = true;
    _1password-gui.enable = true;
    fish.enable = true;
    zsh.enable = true;
  };

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
}
