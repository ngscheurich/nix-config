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
      lua-language-server
      luajit
      mermaid-cli
      mitmproxy
      ngrok
      nmap
      pgformatter
      podman
      pre-commit
      prettier
      pyright
      qemu
      ripgrep
      sd
      shellcheck
      shfmt
      sleek
      soft-serve
      speedtest-go
      sqlfluff
      stylelint
      stylua
      superfile
      tio
      tlrc
      tokei
      tombi
      tree
      tree-sitter
      typescript-language-server
      typst
      usage
      uv
      vale
      vscode-json-languageserver
      w3m
      watchexec
      websocat
      xmlstarlet
      zellij

      # Runtimes
      beam29Packages.elixir_1_20
      beam29Packages.erlang
      bun
      cargo
      deno
      gleam
      go
      nodejs_26
      python3
      rustc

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
