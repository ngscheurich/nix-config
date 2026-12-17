{ lib, pkgs, ... }:
{
  programs.bat = {
    enable = true;
    config.theme = "base16";
  };

  programs.fastfetch = {
    enable = true;
    settings.modules = [
      "title"
      "separator"
      "os"
      "host"
      "kernel"
      "break"
      "cpu"
      "memory"
      "disk"
      "break"
      "localip"
      "publicip"
      "netio"
      "break"
      "terminal"
      "shell"
      "editor"
    ];
  };

  programs.ghostty = {
    enable = true;
    # ghostty-bin is the prebuilt macOS app; nixpkgs only builds ghostty from
    # source on Linux
    package = if pkgs.stdenv.isDarwin then pkgs.ghostty-bin else pkgs.ghostty;
    settings = {
      adjust-cell-height = "20%";
      config-file = "?~/.local/share/barista/ghostty";
      font-family = "Lilex";
      font-size = 12;
      font-synthetic-style = "no-bold,no-italic";
      keybind = "global:opt+backquote=toggle_quick_terminal";
      macos-option-as-alt = lib.mkIf pkgs.stdenv.isDarwin true;
      window-padding-x = 12;
      window-padding-y = 12;
    };
  };

  programs.nh = {
    enable = true;
    darwinFlake = lib.mkIf pkgs.stdenv.isDarwin "/etc/nix-darwin";
  };

  programs.zsh = {
    enable = true;
    autocd = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    defaultKeymap = "viins";
    # Needs a terminal, so it can't be a session variable
    initContent = ''
      export GPG_TTY=$TTY
    '';
    zsh-abbr = {
      enable = true;
      abbreviations = { };
    };
  };

  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
    flags = [ "--disable-up-arrow" ];
    settings = {
      ctrl_n_shortcuts = true;
      enter_accept = true;
      filter_mode_shell_up_key_binding = "directory";
      inline_height = 14;
      invert = false;
      keymap_mode = "vim-insert";
      show_help = false;
      show_tabs = false;
      style = "full";
      sync_address = "https://atuin.bienjensu.net";
    };
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
