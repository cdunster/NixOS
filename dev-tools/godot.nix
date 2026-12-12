{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.hostOptions.devTools.godot = with lib; {
    enable = mkEnableOption "Enable the tooling for Godot game development";
  };

  config =
    let
      cfg = config.hostOptions.devTools.godot;
    in
    lib.mkIf cfg.enable {
      home-manager.sharedModules = [
        {
          home.packages = with pkgs; [
            godot_4 # Create games for freeeeeee
          ];
        }
      ];
    };
}
