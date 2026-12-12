{ config, lib, ... }:
let
  cfg = config.hostOptions;
in
{
  services = {
    # Install firmware updates distributed through LVFS
    fwupd.enable = lib.mkDefault true;

    # Enable CUPS to print documents
    printing.enable = cfg.display.enabled;

    # Enable the GNOME secrets manager support
    gnome.gnome-keyring.enable = cfg.display.enabled;

    # Add support for Flatpaks (requires XDG Desktop Portals from a desktop environment)
    flatpak.enable = cfg.display.enabled;
  };
}
