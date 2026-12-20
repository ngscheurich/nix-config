{
  homebrew = {
    enable = true;
    enableZshIntegration = true;
    enableFishIntegration = true;

    # Sets HOMEBREW_NO_AUTO_UPDATE
    global.autoUpdate = false;

    casks = [
      "cleanshot"
      "daisydisk"
      "fantastical"
      "figma"
      "gpg-suite-no-mail"
      "karabiner-elements"
      "markedit"
      "opal-composer"
      "postico"
      "rex-app"
      "slack"
      "spokenly"
      "tailscale-app"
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
