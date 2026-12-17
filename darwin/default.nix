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
  # Rename files in the way of Home Manager to <name>.backup rather than
  # failing the switch. Stops if that backup already exists.
  home-manager.backupFileExtension = "backup";
}
