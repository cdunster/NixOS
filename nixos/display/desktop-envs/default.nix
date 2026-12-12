{ lib, config, ... }:
let
  displayCfg = config.hostOptions.display;
in
{
  imports = [
    ./cosmic.nix # The COSMIC Desktop Environment
    ./niri.nix # The Niri compositor with the Dux desktop shell enabled
  ];

  options.hostOptions.display.defaultDesktopEnv =
    with lib;
    mkOption {
      type = types.nullOr (types.enum [ "niri" ]);
      description = "The Desktop Environment to use by default";
      default = if displayCfg.desktopEnvs.niri.enable then "niri" else null;
    };

  config = {
    assertions = [
      {
        assertion =
          displayCfg.defaultDesktopEnv != null
          -> displayCfg.desktopEnvs.${displayCfg.defaultDesktopEnv}.enable;
        message = "hostOptions.display.defaultDesktopEnv names a desktop environment that is not enabled";
      }
    ];

    # Enable managing dconf with NixOS and home-manager
    programs.dconf.enable = displayCfg.enabled;
  };
}
