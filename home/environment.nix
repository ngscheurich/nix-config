{ config, lib, pkgs, ... }:
let
  home = config.home.homeDirectory;
in
{
  # Sets XDG_{CACHE,CONFIG,DATA,STATE,BIN}_HOME
  xdg.enable = true;

  home.sessionVariables = lib.mkMerge [
    {
      BASH_SILENCE_DEPRECATION_WARNING = "1";
      BOB_CONFIG = "${config.xdg.configHome}/bob/config.toml";
      BROWSER = "open";
      EDITOR = "nvim";
      ERL_AFLAGS = "-kernel shell_history enabled";
      KERL_CONFIGURE_OPTIONS = "--without-javac";
    }

    (lib.mkIf pkgs.stdenv.isDarwin {
      DEVDIR = "${home}/Developer";
      PLAYDATE_SDK_PATH = "${home}/Developer/PlaydateSDK";
      SSH_AUTH_SOCK = "${home}/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock";
    })
  ];

  # Prepended to PATH in this order
  home.sessionPath = [
    "${config.xdg.dataHome}/bob/nvim-bin"
    "${home}/.local/bin"
    "${home}/go/bin"
  ];
}
