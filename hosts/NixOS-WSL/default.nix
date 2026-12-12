# NixOS-WSL specific options are documented on the NixOS-WSL repository:
# https://github.com/nix-community/NixOS-WSL
#
# Build this config as a `nixos.wsl` package with:
#
# ```
# sudo nix run .#nixosConfigurations.your-hostname.config.system.build.tarballBuilder
# ```
{
  inputs,
  pkgs,
  lib,
  config,
  ...
}:
{
  imports = [
    # include NixOS-WSL modules
    inputs.nixos-wsl.nixosModules.default
  ];

  wsl = {
    enable = true;
    defaultUser = "callum";
  };

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  # Run unpatched, dynamically linked binaries, needed for the VSCode server
  # that the Windows VSCode "WSL" extension installs into the distro
  programs.nix-ld.enable = true;

  # NixOS-WSL enables Mesa for Linux GUI apps through WSLg, which aren't used
  hardware.graphics.enable = lib.mkForce false;

  # Edit files in the Windows VSCode, via its WSL integration
  environment.variables.EDITOR = "code --wait";

  # The wrapped Neovim adds Wayland clipboard tools, which WSL does not use
  programs.neovim.enable = false;

  # Add Neovim as a system package so we have a backup editor in WSL
  environment.systemPackages = [ pkgs.neovim-unwrapped ];

  # The NixOS manual and Info pages are not needed in a terminal-only distro
  documentation.nixos.enable = false;
  documentation.info.enable = false;

  # WSL has no hardware to scan
  system.tools.nixos-generate-config.enable = false;

  # Sound themes, icon themes and MIME data are only for desktop apps
  xdg.sounds.enable = false;
  xdg.icons.enable = false;
  xdg.mime.enable = false;

  # WSL doesn't support udev rules
  services.udev.enable = false;

  # Disable firmware updating via Linux
  services.fwupd.enable = false;

  # WSL follows the Windows clock instead
  services.automatic-timezoned.enable = false;

  # Disable the firewall as it's managed by Windows
  networking.firewall.enable = false;

  # Disable the Linux network manager as it's managed by Windows
  networking.networkmanager.enable = false;

  home-manager.users.${config.wsl.defaultUser} = {
    # MIME data is only for desktop apps
    xdg.mime.enable = false;

    programs = {
      # Claude Code runs from the Windows VSCode instead
      claude-code.enable = false;

      # The Windows VSCode installs its own server and extensions into the distro
      vscode.enable = false;

      # Only the plain system Neovim for quick edits, without the plugins and LSPs
      neovim.enable = false;

      git = {
        # Sign commits with the Gpg4win, shared with VSCode and GitHub Desktop on Windows.
        signing.signer = "/mnt/c/Program Files/GnuPG/bin/gpg.exe";

        # Use Windows SSH command to share authentication with Windows.
        settings.core.sshCommand = "ssh.exe";
      };
    };
  };

  hostOptions = {
    devTools.nix.enable = true;

    # Tailscale runs on the Windows host instead
    tailscale.enable = false;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.11"; # Did you read the comment?
}
