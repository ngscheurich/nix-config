{
  config,
  lib,
  pkgs,
  ...
}:
let
  home = config.home.homeDirectory;
in
{
  # Sets XDG_{CACHE,CONFIG,DATA,STATE,BIN}_HOME
  xdg.enable = true;

  home.sessionVariables = lib.mkMerge [
    {
      EDITOR = "nvim";
      ERL_AFLAGS = "-kernel shell_history enabled";
      KERL_CONFIGURE_OPTIONS = "--without-javac";
    }

    (lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
      BASH_SILENCE_DEPRECATION_WARNING = "1";
      BROWSER = "open";
      DEVDIR = "${home}/Developer";
      PLAYDATE_SDK_PATH = "${home}/Developer/PlaydateSDK";
      SSH_AUTH_SOCK = "${home}/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock";
    })
  ];

  # Prepended to PATH in this order
  home.sessionPath =
    # bob's default folder for its nvim launcher on macOS. With an nvim-bin
    # folder already on PATH, bob leaves shell config alone.
    lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
      "${home}/Library/Application Support/bob/nvim-bin"
    ]
    ++ [
      "${home}/.local/bin"
      "${home}/go/bin"
    ];
}
