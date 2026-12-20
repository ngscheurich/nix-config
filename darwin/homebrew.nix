{
  homebrew = {
    enable = true;
    enableZshIntegration = true;
    enableFishIntegration = true;

    # Sets HOMEBREW_NO_AUTO_UPDATE
    global.autoUpdate = false;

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

    # masApps = {
    #   "Klack" = 6446206067;
    #   "Noir" = 1592917505;
    #   "iA Writer" = 775737590;
    #   "keymapp" = 6472865291;
    # };
  };
}
