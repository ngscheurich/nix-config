{
  programs.zsh = {
    enable = true;
    autocd = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    defaultKeymap = "viins";
    zsh-abbr = {
      enable = true;
      abbreviations = { };
    };
  };

  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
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
