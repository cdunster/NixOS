{ lib, config, pkgs, ... }:
let
  # Write the Matugen placeholder text for the given role
  matugenColour = role: "{{colors.${role}.default.hex}}";

  zellijTemplateFile = pkgs.writeText "zellij.kdl" (lib.hm.generators.toKDL { } {
    themes.matugen = {
      text_unselected = {
        base = matugenColour "on_surface";
        background = matugenColour "surface";
        emphasis_0 = matugenColour "tertiary";
        emphasis_1 = matugenColour "primary";
        emphasis_2 = matugenColour "secondary";
        emphasis_3 = matugenColour "on_surface_variant";
      };
      text_selected = {
        base = matugenColour "on_secondary_container";
        background = matugenColour "secondary_container";
        emphasis_0 = matugenColour "tertiary";
        emphasis_1 = matugenColour "primary";
        emphasis_2 = matugenColour "secondary";
        emphasis_3 = matugenColour "on_surface_variant";
      };
      ribbon_unselected = {
        base = matugenColour "on_surface_variant";
        background = matugenColour "surface_container_high";
        emphasis_0 = matugenColour "tertiary";
        emphasis_1 = matugenColour "primary";
        emphasis_2 = matugenColour "secondary";
        emphasis_3 = matugenColour "on_surface";
      };
      ribbon_selected = {
        base = matugenColour "on_primary";
        background = matugenColour "primary";
        emphasis_0 = matugenColour "on_primary";
        emphasis_1 = matugenColour "on_primary";
        emphasis_2 = matugenColour "on_primary";
        emphasis_3 = matugenColour "on_primary";
      };
      frame_selected = {
        base = matugenColour "primary";
        background = matugenColour "surface";
        emphasis_0 = matugenColour "tertiary";
        emphasis_1 = matugenColour "primary";
        emphasis_2 = matugenColour "secondary";
        emphasis_3 = matugenColour "on_surface_variant";
      };
      frame_highlight = {
        base = matugenColour "tertiary";
        background = matugenColour "surface";
        emphasis_0 = matugenColour "tertiary";
        emphasis_1 = matugenColour "primary";
        emphasis_2 = matugenColour "secondary";
        emphasis_3 = matugenColour "on_surface_variant";
      };
      frame_unselected = {
        base = matugenColour "outline";
        background = matugenColour "surface";
        emphasis_0 = matugenColour "tertiary";
        emphasis_1 = matugenColour "primary";
        emphasis_2 = matugenColour "secondary";
        emphasis_3 = matugenColour "on_surface_variant";
      };
      table_title = {
        base = matugenColour "primary";
        background = matugenColour "surface";
        emphasis_0 = matugenColour "tertiary";
        emphasis_1 = matugenColour "primary";
        emphasis_2 = matugenColour "secondary";
        emphasis_3 = matugenColour "on_surface_variant";
      };
      table_cell_selected = {
        base = matugenColour "on_secondary_container";
        background = matugenColour "secondary_container";
        emphasis_0 = matugenColour "tertiary";
        emphasis_1 = matugenColour "primary";
        emphasis_2 = matugenColour "secondary";
        emphasis_3 = matugenColour "on_surface_variant";
      };
      table_cell_unselected = {
        base = matugenColour "on_surface";
        background = matugenColour "surface";
        emphasis_0 = matugenColour "tertiary";
        emphasis_1 = matugenColour "primary";
        emphasis_2 = matugenColour "secondary";
        emphasis_3 = matugenColour "on_surface_variant";
      };
      list_selected = {
        base = matugenColour "on_secondary_container";
        background = matugenColour "secondary_container";
        emphasis_0 = matugenColour "tertiary";
        emphasis_1 = matugenColour "primary";
        emphasis_2 = matugenColour "secondary";
        emphasis_3 = matugenColour "on_surface_variant";
      };
      list_unselected = {
        base = matugenColour "on_surface";
        background = matugenColour "surface";
        emphasis_0 = matugenColour "tertiary";
        emphasis_1 = matugenColour "primary";
        emphasis_2 = matugenColour "secondary";
        emphasis_3 = matugenColour "on_surface_variant";
      };
      exit_code_success = {
        base = matugenColour "primary";
        background = matugenColour "surface";
        emphasis_0 = matugenColour "primary";
        emphasis_1 = matugenColour "primary";
        emphasis_2 = matugenColour "primary";
        emphasis_3 = matugenColour "primary";
      };
      exit_code_error = {
        base = matugenColour "error";
        background = matugenColour "surface";
        emphasis_0 = matugenColour "error";
        emphasis_1 = matugenColour "error";
        emphasis_2 = matugenColour "error";
        emphasis_3 = matugenColour "error";
      };
    };
  });
in
{
  homeOptions.matugen.templates.zellij = {
    input_path = "${zellijTemplateFile}";
    output_path = "${config.xdg.configHome}/zellij/themes/matugen.kdl";
  };
}
