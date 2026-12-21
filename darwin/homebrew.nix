{
  homebrew = {
    enable = true;
    enableZshIntegration = true;
    enableFishIntegration = true;

    # Sets HOMEBREW_NO_AUTO_UPDATE
    global.autoUpdate = false;

    # Uninstall anything from Homebrew that isn't declared in this config
    onActivation.cleanup = "uninstall";

    # Every macOS GUI app comes from here rather than Nix, so the apps can
    # update themselves
    casks = [
      "1password"
      "appcleaner"
      "cleanshot"
      "daisydisk"
      "fantastical"
      "figma"
      "ghostty"
      "gpg-suite-no-mail"
      "homerow"
      "karabiner-elements"
      "keycastr"
      "linearmouse"
      "livebook"
      "markedit"
      "obsidian"
      "opal-composer"
      "postico"
      "postman"
      "raycast"
      "rex-app"
      "slack"
      "spokenly"
      "tailscale-app"
      "utm"
      "zed"
      "zen"
    ];
  };
}
