{ pkgs, ... }:
{
  imports = [
    ./defaults.nix
    ./homebrew.nix
  ];

  system.stateVersion = 7;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  # Weekly: drop generations older than 60 days, then deduplicate the store
  nix.gc = {
    automatic = true;
    options = "--delete-older-than 60d";
  };
  nix.optimise.automatic = true;

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    vim
    git
  ];

  fonts.packages = [
    # Lilex 2.630 is newer than the 2.700 in nixpkgs, despite the number. Drop
    # the override once nixpkgs has a later release.
    (pkgs.lilex.overrideAttrs (
      finalAttrs: _: {
        version = "2.630";
        src = pkgs.fetchurl {
          url = "https://github.com/mishamyrt/Lilex/releases/download/${finalAttrs.version}/Lilex.zip";
          hash = "sha256-yUa/Ai8iiVeZ62m8xfIxjtQInk40uQBU39eO1TFnKOA=";
        };
      }
    ))
    pkgs.nerd-fonts.symbols-only
  ];

  programs = {
    _1password.enable = true;
    fish.enable = true;
    zsh.enable = true;
  };

  security.pam.services.sudo_local = {
    touchIdAuth = true;
    # Makes Touch ID work inside Zellij
    reattach = true;
  };

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  # Rename files in the way of Home Manager to <name>.backup rather than
  # failing the switch. Stops if that backup already exists.
  home-manager.backupFileExtension = "backup";
}
