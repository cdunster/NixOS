{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.hostOptions.devTools.go = with lib; {
    enable = mkEnableOption "Enable the tooling for Go development";
  };

  config =
    let
      cfg = config.hostOptions.devTools.go;
    in
    lib.mkIf cfg.enable {
      home-manager.sharedModules = [
        {
          programs.helix.extraPackages = with pkgs; [
            gopls # Go LSP
          ];

          programs.neovim.extraPackages = with pkgs; [
            gopls # Go LSP
          ];
        }
      ];
    };
}
