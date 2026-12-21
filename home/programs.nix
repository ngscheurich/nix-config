{
  config,
  lib,
  pkgs,
  ...
}:
{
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

  programs.bat = {
    enable = true;
    config.theme = "base16";
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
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
    # On macOS the app comes from Homebrew so it can update itself; only the
    # config is managed here
    package = if pkgs.stdenv.hostPlatform.isDarwin then null else pkgs.ghostty;
    # Bat's Ghostty syntax ships with the package, so it needs one
    installBatSyntax = !pkgs.stdenv.hostPlatform.isDarwin;
    settings = {
      adjust-cell-height = "20%";
      config-file = "?~/.local/share/barista/ghostty";
      font-family = "Lilex";
      font-size = 12;
      font-synthetic-style = "no-bold,no-italic";
      keybind = "global:opt+backquote=toggle_quick_terminal";
      macos-option-as-alt = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin true;
      window-padding-x = 12;
      window-padding-y = 12;
    };
  };

  programs.lazygit = {
    enable = true;
    settings.gui.theme.selectedLineBgColor = [ "black" ];
  };

  # Runtimes come from Nix (see packages.nix); mise stays for projects that
  # pin their own versions
  programs.mise.enable = true;

  programs.nh = {
    enable = true;
    darwinFlake = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin "/etc/nix-darwin";
  };

  programs.posting = {
    enable = true;
    settings.keymap.toggle-collection = "ctrl+b";
  };

  programs.vim = {
    enable = true;
    # The module always appends vim-sensible to this list; mkForce replaces it.
    plugins = lib.mkForce [ ];
    settings = {
      expandtab = true;
      hidden = true;
      ignorecase = true;
      modeline = true;
      number = true;
      shiftwidth = 2;
      smartcase = true;
      tabstop = 2;
      undofile = true;
    };
    extraConfig = ''
      syntax enable
      colorscheme habamax

      let g:loaded_netrwPlugin      = 0
      let g:loaded_python_provider  = 0
      let g:loaded_python3_provider = 0
      let g:loaded_ruby_provider    = 0
      let g:loaded_node_provider    = 0
      let g:loaded_perl_provider    = 0

      set cursorline
      set fillchars+=vert:│
      set foldlevel=99
      set foldmethod=indent
      set grepprg=rg\ --vimgrep
      set laststatus=2
      set noshowmode
      set noswapfile
      set scrolloff=10
      set shortmess+=c
      set signcolumn=yes
      set smartindent
      set softtabstop=2
      set splitbelow
      set splitright
      set termguicolors
      set updatetime=1000
    '';
  };

  # Merged into Zed's own settings.json and keymap.json on each switch, so Zed
  # can still save changes; settings set here win on the next switch
  programs.zed-editor = {
    enable = true;
    # On macOS the app comes from Homebrew so it can update itself
    package = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin null;

    extensions = [
      "elixir"
      "nix"
    ];

    userSettings = {
      buffer_font_fallbacks = [ "Symbols Nerd Font Mono" ];
      buffer_font_size = 13;
      git.inline_blame = {
        enabled = false;
        show_commit_summary = true;
      };
      languages =
        lib.genAttrs [ "Elixir" "EEx" "HEEx" ] (_: {
          language_servers = [
            "expert"
            "!elixir-ls"
            "..."
          ];
        })
        // {
          Nix = {
            formatter.external.command = "nixfmt";
            language_servers = [ "nixd" ];
          };
        };
      ui_font_size = 15;
      vim_mode = true;
    };

    userKeymaps = [ ];
  };

  programs.zellij = {
    enable = true;
    # Kept as KDL rather than rewritten in Nix
    extraConfig = builtins.readFile ./config/zellij.kdl;
  };

  programs.zsh = {
    enable = true;
    autocd = true;
    autosuggestion.enable = true;
    defaultKeymap = "viins";
    # Already the default with xdg.enable and stateVersion 26.05 or later.
    # ~/.zshenv sets ZDOTDIR to this.
    dotDir = "${config.xdg.configHome}/zsh";
    initContent = ''
      # Needs a terminal, so it can't be a session variable
      export GPG_TTY=$TTY

      # System-local environment
      if [ -e "$HOME/.env" ]; then source "$HOME/.env"; fi
    '';
    syntaxHighlighting.enable = true;
    zsh-abbr = {
      enable = true;
      abbreviations = {
        cls = "clear";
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
        ta = "tmux attach -t";
        tx = "tmux";
        vimdiff = "nvim -d";
        weather = "curl wttr.in";
      };
    };
  };
}
