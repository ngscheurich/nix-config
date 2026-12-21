{ lib, pkgs, ... }:
{
  home.packages = lib.mkMerge [
    (with pkgs; [
      # Cloud
      awscli2
      flyctl

      # Containers and VMs
      colima
      docker-buildx
      docker-client
      docker-compose
      docker-credential-helpers
      podman
      qemu

      # Development tools
      exercism
      gomplate
      just
      tokei
      usage
      uv
      watchexec

      # Documents and media
      ghostscript
      glow
      imagemagick
      mermaid-cli
      typst

      # Editor
      # nixpkgs builds bob's completions by running bob, which fails in the
      # build and leaves its error in the fish completion file. Skip them.
      (bob-nvim.overrideAttrs { postInstall = ""; })
      # Fallback until bob installs a version; bob's comes first on PATH
      neovim
      tree-sitter

      # Encryption
      gnupg
      gpg-tui

      # Files and text
      dust
      eza
      fd
      jq
      ripgrep
      sd
      tree
      xmlstarlet

      # Formatters and linters
      eslint_d
      fnlfmt
      kulala-fmt
      nixfmt
      pgformatter
      prettier
      ruff
      shellcheck
      shfmt
      sleek
      sqlfluff
      stylelint
      stylua
      tombi
      vale

      # Git
      gh
      hunk
      pre-commit
      soft-serve

      # Language servers
      bash-language-server
      beam29Packages.expert
      fish-lsp
      gopls
      just-lsp
      lua-language-server
      nixd
      pyright
      typescript-language-server
      vscode-json-languageserver

      # Networking
      curl
      frp
      httpie
      mitmproxy
      ngrok
      nmap
      speedtest-go
      websocat

      # Runtimes
      beam29Packages.elixir_1_20
      beam29Packages.erlang
      bun
      cargo
      deno
      gleam
      go
      luajit
      nodejs_26
      python3
      rustc

      # Shell and terminal
      bashInteractive
      gum
      superfile
      tlrc
      w3m

      # System
      bottom
      htop
      tio
    ])

    # GUI apps on macOS come from Homebrew (darwin/homebrew.nix) so they can
    # update themselves
    (lib.mkIf (!pkgs.stdenv.hostPlatform.isDarwin) (
      with pkgs;
      [
        livebook
        obsidian
        postman
      ]
    ))

    (lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (
      with pkgs;
      [
        # CLI
        dockutil
        mas
        pngpaste
      ]
    ))
  ];
}
