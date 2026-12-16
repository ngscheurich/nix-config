{ pkgs, ... }:
{
  imports = [
    ./defaults.nix
    ./homebrew.nix
  ];

  # nix-darwin release you first installed with; don't bump it casually
  system.stateVersion = 7;
  system.primaryUser = "nscheurich";
  users.users.nscheurich.home = "/Users/nscheurich";

  # If you use Determinate Nix, replace this line with: nix.enable = false;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [ vim git ];

  programs = {
    _1password.enable = true;
    _1password-gui.enable = true;
    zsh.enable = true;
  };

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
}
