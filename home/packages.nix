{ pkgs, ... }:
{
  home.packages = with pkgs; [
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
    dockutil
    dust
    e2fsprogs
    eslint_d
    exercism
    eza
    fd
    fish
    fish-lsp
    flyctl
    fnlfmt
    frp
    fzf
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
    libgccjit
    libossp_uuid
    libressl
    llvm
    luajit
    mas
    mermaid-cli
    nmap
    pgformatter
    pkgconf
    pngpaste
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
    zoxide

    # GUI
    # appcleaner
    # beeper
    # blender
    # firefox
    # homerow
    # keycastr
    # linearmouse
    # livebook
    # mitmproxy
    # ngrok
    # obsidian
    # postman
    # raycast
    # utm
    # zed-editor
  ];
}
