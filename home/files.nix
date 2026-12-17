# Standalone config files: dotfiles that aren't owned by a program module
{ pkgs, ... }:
let
  toml = pkgs.formats.toml { };
  yaml = pkgs.formats.yaml { };
in
{
  editorconfig = {
    enable = true;
    settings."*" = {
      charset = "utf-8";
      end_of_line = "lf";
      indent_size = 2;
      indent_style = "space";
      insert_final_newline = true;
      trim_trailing_whitespace = true;
    };
  };

  # Config files for tools without a Home Manager module
  xdg.configFile = {
    "barista/config.toml".source = toml.generate "barista-config.toml" {
      icon = "󰅶 ";
    };

    "glow/glow.yml".source = yaml.generate "glow.yml" {
      mouse = false;
      pager = false;
      style = "auto";
      width = 80;
    };

    "tombi/config.toml".source = toml.generate "tombi-config.toml" {
      format.rules.line-width = 80;
      toml-version = "v1.0.0";
    };
  };
}
