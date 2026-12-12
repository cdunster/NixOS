{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.hostOptions.devTools.python = with lib; {
    enable = mkEnableOption "Enable the tooling for Python development";
  };

  config =
    let
      cfg = config.hostOptions.devTools.python;
    in
    lib.mkIf cfg.enable {
      home-manager.sharedModules = [
        {
          programs.helix.extraPackages = with pkgs; [
            pyright # Python LSP
          ];

          programs.neovim.extraPackages = with pkgs; [
            pyright # Python LSP
          ];
        }
      ];
    };
}
