{ pkgs, ... }:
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
    package = pkgs.ghostty-bin;
    settings = {
      adjust-cell-height = "20%";
      config-file = "?~/.local/share/barista/ghostty";
      font-family = "Lilex";
      font-size = 12;
      font-synthetic-style = "no-bold,no-italic";
      keybind = "global:opt+backquote=toggle_quick_terminal";
      macos-option-as-alt = true;
      window-padding-x = 12;
      window-padding-y = 12;
    };
  };

  programs.nh = {
    enable = true;
    darwinFlake = "/etc/nix-darwin";
  };
}
