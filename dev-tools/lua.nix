{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.hostOptions.devTools.lua = with lib; {
    enable = mkEnableOption "Enable the tooling for Lua development";
  };

  config =
    let
      cfg = config.hostOptions.devTools.lua;
    in
    lib.mkIf cfg.enable {
      home-manager.sharedModules = [
        {
          programs.helix.extraPackages = with pkgs; [
            lua-language-server # Lua LSP
          ];

          programs.neovim.extraPackages = with pkgs; [
            lua-language-server # Lua LSP
          ];
        }
      ];
    };
}
