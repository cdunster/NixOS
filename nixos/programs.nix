{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.hostOptions = with lib; {
    enableVirtualBox = mkEnableOption "Enable VirtualBox program with extension pack";
  };

  config =
    let
      cfg = config.hostOptions;
    in
    {
      # Override default packages (removes nano and others)
      environment.defaultPackages = [ ];

      # System packages, installed for all users and can have root privileges
      environment.systemPackages =
        with pkgs;
        lib.lists.optionals cfg.display.enabled [
          gparted # Disk partition management GUI
        ];

      programs = {
        # Enable the fish shell system-wide
        fish = {
          enable = true;
          # Translate configured environment to native fish using babelfish
          useBabelfish = true;
        };

        # Disable Nano text editor as we use Neovim
        nano.enable = false;

        # Enable neovim and set as the system's default editor
        neovim = {
          enable = lib.mkDefault true;
          defaultEditor = lib.mkDefault true;
        };

        # Enable the GNU Privacy Guard agent for managing GPG keys
        gnupg.agent.enable = true;

        # GUI for managing the GNOME keyring secrets manager
        seahorse.enable = cfg.display.enabled;

        # Add support for running AppImages directly
        appimage = lib.mkIf cfg.display.enabled {
          enable = true;
          binfmt = true;
        };
      };

      # Enable VirtualBox with the expansion pack
      virtualisation.virtualbox.host = lib.mkIf cfg.enableVirtualBox {
        enable = true;
        enableExtensionPack = true;
      };
    };
}
