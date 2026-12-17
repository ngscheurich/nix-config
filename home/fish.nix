{ lib, pkgs, ... }:
{
  programs.fish = {
    enable = true;

    completions = {
      grim = builtins.readFile ./fish/completions/grim.fish;
      repeat = builtins.readFile ./fish/completions/repeat.fish;
    };

    functions = {
      cm_sync = {
        description = "Sync an XDG_CONFIG_HOME directory with chezmoi";
        body = ''
          if test (count $argv) -ne 1
            echo (set_color red)"cm_sync: requires one argument"(set_color normal) >&2
            return 1
          end

          set -l config_dir $argv[1]
          set -l target $CHEZMOI_WORKING_TREE/home/dot_config/$config_dir
          set -l source $XDG_CONFIG_HOME/$config_dir

          rm -rf $target
          cp -R $source $target
        '';
      };

      # https://github.com/junegunn/fzf/wiki/Examples-(fish)#git
      fco = {
        description = "Fuzzy-find and checkout a Git branch";
        body = ''
          git branch --all \
            | grep -v HEAD \
            | string trim \
            | fzf \
            | read -l result
          and git checkout "$result"
        '';
      };

      fish_greeting = "";

      # https://github.com/junegunn/fzf/wiki/Examples#processes
      fkill = {
        description = "Fuzzy-find and kill a process";
        body = ''
          set -l signal 9
          set -q argv[1]; and set signal $argv[1]
          set -l pids (ps -ef | sed 1d | fzf -m | awk '{print $2}')
          test -n "$pids"; and kill -$signal $pids
        '';
      };

      # https://github.com/junegunn/fzf/wiki/Examples-(fish)#ssh
      fssh = {
        description = "Fuzzy-find an ssh host and ssh into it";
        body = ''
          rg --ignore-case '^host [^*]' ~/.ssh/config | cut -d ' ' -f 2 | fzf | read -l result
          and ssh "$result"
        '';
      };

      maybe_source = {
        description = "Source a file if it exists";
        argumentNames = "filepath";
        body = ''
          if test -e "$filepath"
            source "$filepath"
          end
        '';
      };

      # Uses macOS `open`
      mdv = lib.mkIf pkgs.stdenv.isDarwin {
        description = "Preview Markdown file on mdview.io";
        body = ''open "https://mdview.io/#mvd=zip:"(zip -q -j - $argv[1] | base64)'';
      };

      tailscale = lib.mkIf pkgs.stdenv.isDarwin "/Applications/Tailscale.app/Contents/MacOS/Tailscale $argv";

      zjp = {
        description = "Attach to or create a zellij session named after the current directory";
        body = ''
          set -l session_name (basename (pwd))

          if zellij list-sessions | grep -q "^$session_name"
            zellij attach $session_name
          else
            zellij --session $session_name
          end
        '';
      };
    };

    interactiveShellInit = lib.mkMerge [
      # Changing the key bindings resets every binding, so this has to run
      # before the integrations (fzf is at 200) bind their keys
      (lib.mkOrder 100 ''
        set -g fish_key_bindings fish_hybrid_key_bindings

        # Use blinky cursor
        set -g fish_cursor_default block blink
        set -g fish_cursor_insert line blink
        set -g fish_cursor_replace_one underscore blink
        set -g fish_cursor_visual block blink
      '')

      ''
        # Needs a terminal, so it can't be a session variable
        set -gx GPG_TTY (tty)

        ~/.local/bin/mise activate fish | source
      ''

      # After fzf binds its keys
      (lib.mkAfter ''
        bind --erase --mode insert ctrl-t
        bind --mode insert ctrl-f fzf-file-widget
      '')
    ];

    plugins = [
      { name = "bang-bang"; inherit (pkgs.fishPlugins.bang-bang) src; }
      { name = "pisces"; inherit (pkgs.fishPlugins.pisces) src; }
    ];

    shellAbbrs = {
      cls = "clear";
      cm = "chezmoi";
      g = "git";
      G = "lazygit";
      ga = "git add";
      gci = "git commit";
      gcl = "git clone";
      gco = "git checkout";
      gd = "git diff";
      gg = "git log --all --decorate --oneline --graph";
      gl = "git log --oneline";
      gp = "git pull";
      gP = "git push";
      gr = "git rebase";
      gs = "git status";
      gsw = "git switch";
      l = "eza";
      la = "eza --all --long";
      ll = "eza --long";
      ls = "eza";
      lt = "eza --tree";
      n = "nvim";
      ns = "nvim -S";
      serve = "python -m http.server";
      sp = "spirit";
      spa = "spirit agent";
      spb = "spirit brief";
      sps = "spirit server";
      spw = "spirit workspace";
      vimdiff = "nvim -d";
      weather = "curl wttr.in";
      zj = "zellij";
    };

    shellInit = ''
      # System-local environment
      maybe_source "$HOME/.env.fish"

      # Barista theme
      maybe_source "$XDG_DATA_HOME/barista/shell.fish"
    '';
  };

  programs.fzf = {
    enable = true;
    defaultOptions = [
      "--prompt='❯ '"
      "--border=sharp"
      "--info=inline-right"
      "--highlight-line"
      "--multi"
    ];
    # zsh gets ctrl-r from atuin
    enableZshIntegration = false;
    # Atuin owns ctrl-r
    historyWidget.command = "";
  };

  programs.zoxide.enable = true;

  # Longer functions stay as files
  xdg.configFile = {
    "fish/functions/commrev.fish".source = ./fish/functions/commrev.fish;
    "fish/functions/locratio.fish".source = ./fish/functions/locratio.fish;
    "fish/functions/repeat.fish".source = ./fish/functions/repeat.fish;
  };
}
