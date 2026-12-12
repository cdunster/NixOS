{ lib, config, ... }:
let
  displayCfg = config.hostOptions.display;
in
{
  imports = [
    ./display-managers.nix
    ./desktop-envs
  ];

  options.hostOptions.display.enabled =
    with lib;
    mkOption {
      type = types.bool;
      description = "Whether a GUI environment is enabled. Derived from the enabled desktop environments.";
      default = any (de: de.enable) (attrValues displayCfg.desktopEnvs);
      readOnly = true;
    };
}
