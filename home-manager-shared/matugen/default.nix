{ lib, config, pkgs, ... }:
let
  toml = pkgs.formats.toml { };
in
{
  imports = [
    ./zellij.nix
  ];

  options.homeOptions.matugen.templates = with lib; mkOption {
    description = "The templates that Dux Shell runs through Matugen when the theme changes.";
    default = { };
    type = types.attrsOf (types.submodule {
      options = {
        input_path = mkOption {
          type = types.str;
          description = "The path to the Matugen template.";
        };
        output_path = mkOption {
          type = types.str;
          description = "The path where Matugen writes the result.";
        };
      };
    });
  };

  config.xdg.configFile."matugen/config.toml".source =
    toml.generate "matugen-config.toml" { templates = config.homeOptions.matugen.templates; };
}
