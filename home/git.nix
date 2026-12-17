{ config, ... }:
let
  email = "nick@scheurich.me";
  signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBzHyqJW+HIsWjMesMW/i6QPHaaQ9UsUIoONMH9yqPjN";
  allowedSigners = "${config.xdg.configHome}/git/allowed_signers";
in
{
  # Lets git verify commits signed with this key (git log --show-signature)
  xdg.configFile."git/allowed_signers".text = ''
    ${email} namespaces="git" ${signingKey}
  '';

  programs.git = {
    enable = true;
    lfs.enable = true;

    signing = {
      format = "ssh";
      key = signingKey;
      signByDefault = true;
    };

    ignores = [
      # Compiled source
      "*.com"
      "*.class"
      "*.dll"
      "*.exe"
      "*.o"
      "*.so"

      # Packages
      "*.7z"
      "*.dmg"
      "*.gz"
      "*.iso"
      "*.jar"
      "*.rar"
      "*.tar"
      "*.zip"

      # Logs and databases
      "*.log"
      "*.sqlite"

      # OS-generated files
      ".DS_Store"
      ".DS_Store?"
      "._*"
      ".Spotlight-V100"
      ".Trashes"
      "ehthumbs.db"
      "Thumbs.db"

      # Temporary files
      "*.swp"
      "*.swo"
      "*~"

      # Tags
      "tags"

      # Project notes
      "TODO.md"
      "TODO.org"
      "NOTES.md"
      "NOTES.org"

      # Vim
      ".netrwhist"
      "Session.vim"

      # Emacs
      ".dir-locals.el"

      # Secrets
      ".env"
      ".env.staging"
      ".env.production"

      # Elixir
      ".lexical"
      "__scratch__.ex"

      # Projections
      ".projections.json"

      # Miscellaneous project files
      "requests.http"
      ".sqllsrc.json"

      # direnv caches
      ".direnv/"

      # Local tmux configs
      ".tmux.local.conf"

      # Aider
      ".aider*"

      # Local project setup
      "mise.local.toml"
    ];

    settings = {
      user = {
        name = "N. G. Scheurich";
        inherit email;
      };
      alias = {
        am = "commit --amend --message";
        br = "branch";
        cm = "commit";
        cma = "commit --all";
        cmf = "commit --fixup";
        cmp = "commit --patch";
        co = "checkout";
        d = "diff";
        dl = "log -p --ext-diff";
        ds = "show --ext-diff";
        fu = "!~/.local/share/grimoire/git_fuckup.sh";
        prov = "!~/.local/share/grimoire/git_provenance.sh";
        pub = "push --set-upstream origin HEAD";
        rb = "rebase";
        rba = "rebase --abort";
        rbc = "rebase --continue";
        st = "status";
        unstage = "reset --soft HEAD^";
      };
      commit.verbose = true;
      core = {
        editor = "nvim";
        pager = "hunk pager";
      };
      fetch = {
        prune = true;
        prunetags = true;
      };
      gpg.ssh.allowedSignersFile = allowedSigners;
      help.autocorrect = "prompt";
      merge = {
        conflictstyle = "zdiff3";
        tool = "vimdiff";
      };
      pull.ff = "only";
      push = {
        default = "current";
        autoSetupRemote = true;
      };
      rebase.autosquash = true;
    };
  };
}
