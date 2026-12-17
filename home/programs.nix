{ config, lib, pkgs, ... }:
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
    # Already the default with xdg.enable and stateVersion 26.05 or later.
    # ~/.zshenv sets ZDOTDIR to this.
    dotDir = "${config.xdg.configHome}/zsh";
    autocd = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    defaultKeymap = "viins";
    initContent = ''
      # Needs a terminal, so it can't be a session variable
      export GPG_TTY=$TTY

      # System-local environment
      if [ -e "$HOME/.env" ]; then source "$HOME/.env"; fi

      eval "$(mise activate zsh)"
    '';
    zsh-abbr = {
      enable = true;
      abbreviations = {
        cls = "clear";
        cm = "chezmoi";
        G = "lazygit";
        g = "git";
        gP = "git push";
        ga = "git add";
        gci = "git commit";
        gcl = "git clone";
        gco = "git checkout";
        gsw = "git switch";
        gd = "git diff";
        gg = "git log --all --decorate --oneline --graph";
        gl = "git log --oneline";
        gp = "git pull";
        gr = "git rebase";
        gs = "git status";
        l = "eza";
        ls = "eza";
        la = "eza --all --long";
        ll = "eza --long";
        lt = "eza --tree";
        n = "nvim";
        ns = "nvim -S";
        serve = "python -m http.server";
        vimdiff = "nvim -d";
        weather = "curl wttr.in";
        tx = "tmux";
        ta = "tmux attach -t";
      };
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
