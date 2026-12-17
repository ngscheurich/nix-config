{ lib, pkgs, ... }:
{
  home.packages = lib.mkMerge [
    (with pkgs; [
      # CLI
      awscli2
      bash-language-server
      bashInteractive
      bob-nvim
      bottom
      colima
      curl
      docker-buildx
      docker-client
      docker-compose
      docker-credential-helpers
      dust
      eslint_d
      exercism
      eza
      fd
      fish-lsp
      flyctl
      fnlfmt
      frp
      gcc
      gh
      ghostscript
      glow
      gnupg
      gomplate
      gopls
      gpg-tui
      gum
      htop
      httpie
      hunk
      imagemagick
      jq
      just
      just-lsp
      lazygit
      luajit
      mermaid-cli
      mitmproxy
      ngrok
      nmap
      pgformatter
      podman
      pre-commit
      pyright
      qemu
      ripgrep
      sd
      sleek
      soft-serve
      speedtest-go
      sqlfluff
      stylelint
      superfile
      tio
      tlrc
      tokei
      tree
      tree-sitter
      typst
      vale
      w3m
      watchexec
      websocat
      xmlstarlet
      zellij

      # GUI
      livebook
      obsidian
      postman
      zed-editor
    ])

    (lib.mkIf pkgs.stdenv.isDarwin (with pkgs; [
      # CLI
      dockutil
      mas
      pngpaste

      # GUI
      appcleaner
      homerow
      keycastr
      linearmouse
      raycast
      utm
    ]))
  ];
}
