{ lib, config, pkgs, ... }: {
  options.hostOptions.devTools.dart = with lib; {
    enable = mkEnableOption "Enable the tooling for Dart and Flutter development";
  };

  config =
    let
      cfg = config.hostOptions.devTools.dart;
    in
    lib.mkIf cfg.enable {
      home-manager.sharedModules = [
        {
          programs.neovim.plugins = with pkgs.vimPlugins; [
            flutter-tools-nvim # Advanced LSP features for Flutter
          ];
        }
      ];
    };
}
