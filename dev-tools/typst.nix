{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.hostOptions.devTools.typst = with lib; {
    enable = mkEnableOption "Enable the tooling for Typst development";
  };

  config =
    let
      cfg = config.hostOptions.devTools.typst;
    in
    lib.mkIf cfg.enable {
      home-manager.sharedModules = [
        {
          programs.neovim.extraPackages = with pkgs; [
            tinymist # Typst LSP
          ];
        }
      ];
    };
}
