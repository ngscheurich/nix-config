{ lib, ... }:
{
  programs.starship = {
    enable = true;
    settings = {
      format = lib.concatStrings [
        "$username"
        "$hostname"
        "$directory"
        "$git_branch"
        "$git_commit"
        "$git_state"
        "$git_status"
        "$cmd_duration"
        "$line_break"
        "$jobs"
        "$battery"
        "$container"
        "$netns"
        "$character"
      ];
      directory.substitutions = [
        {
          from = ''[\x00-\x1f\x7f-\x9f]'';
          to = "?";
          regex = true;
        }
      ];
      docker_context = {
        format = "[$symbol$context]($style)";
        symbol = " ";
      };
      bun = { symbol = " "; };
      deno = { symbol = "󱍢 "; };
      elixir = { symbol = " "; };
      elm = { symbol = " "; };
      erlang = { symbol = " "; };
      fennel = { symbol = " "; };
      gleam = { symbol = "󰦥 "; };
      golang = { symbol = " "; };
      hostname = { ssh_symbol = " "; };
      haxe = { symbol = " "; };
      kotlin = { symbol = " "; };
      lua = { symbol = " "; };
      nodejs = { symbol = " "; };
      ocaml = { symbol = " "; };
      perl = { symbol = " "; };
      php = { symbol = " "; };
      purescript = { symbol = " "; };
      python = { symbol = " "; };
      ruby = { symbol = " "; };
      rust = { symbol = " "; };
      typst = { symbol = " "; };
      swift = { symbol = " "; };
      zig = { symbol = " "; };
    };
  };
}
