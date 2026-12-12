{ lib, config, ... }:
let
  displayCfg = config.hostOptions.display;
in
{
  options.hostOptions.display.manager =
    with lib;
    mkOption {
      type = types.nullOr (types.enum [ "dux-greeter" ]);
      description = "The Display Manager to use";
      default = if displayCfg.enabled then "dux-greeter" else null;
    };

  config = {
    # Use the Display Manager from Dux Labs, goes with the Dux Shell (f.k.a DankMaterialShell)
    services.displayManager.dux-greeter = lib.mkIf (displayCfg.manager == "dux-greeter") {
      enable = true;
      compositor.name = displayCfg.defaultDesktopEnv;
    };
  };
}
