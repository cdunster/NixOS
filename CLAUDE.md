# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a flake-based NixOS configuration repository that uses home-manager for user-level package and configuration management. The repository uses a modular architecture where each feature or application has its own Nix module file.

## Essential Commands

### Building and Switching Configurations

```bash
# Build and activate the NixOS configuration (requires sudo)
sudo nixos-rebuild switch

# Build without activating (test build)
sudo nixos-rebuild build

# Build a VM for testing (no sudo required)
nixos-rebuild build-vm
```

### WSL Tarball

```bash
# Build the NixOS-WSL tarball for the NixOS-WSL host
sudo nix run .#nixosConfigurations.NixOS-WSL.config.system.build.tarballBuilder
```

### Flake Management

```bash
# Update all flake inputs
nix flake update

# Update a specific input (e.g., nixpkgs)
nix flake lock --update-input nixpkgs

# Check flake for errors
nix flake check
```

### Formatting

`nix fmt` formats the whole repo with `nixfmt-tree`, set as the flake `formatter`. The `hostOptions.devTools.nix` module installs `nixfmt` for editors, which call it directly.

```bash
# Format the whole repo
nix fmt

# Format a specific file
nixfmt path/to/file.nix
```

## Architecture

### Flake Structure

The flake automatically discovers all hosts from the `hosts/` directory and creates a `nixosSystem` configuration for each one. Current hosts: `MiFW13` (Framework 13 laptop) and `NixOS-WSL` (WSL distro). Each host configuration:

1. Sets `networking.hostName` to the directory name
2. Imports `./hosts/<hostName>` for host-specific configuration
3. Imports the shared system modules `./nixos`, `./users` and `./dev-tools`
4. Imports the home-manager NixOS module and sets `./home-manager-shared` as a home-manager `sharedModules` entry for all users

### Configuration Hierarchy

```
flake.nix                          # Entry point - auto-discovers hosts
├── hosts/<hostname>/              # Per-host configuration
│   ├── default.nix                # Host-specific options and hardware imports
│   └── hardware-configuration.nix # Auto-generated hardware config (not on WSL)
├── nixos/                         # System modules shared by all hosts
├── users/<user>/                  # System user definition
│   └── home-manager/              # Home-manager modules for this user only
├── home-manager-shared/           # Home-manager modules for all users
└── dev-tools/                     # One module per development toolchain
```

### Module Organization

Each module file:
- Defines options under `hostOptions.<feature>`
- Configures the feature when enabled via `hostOptions`
- May import submodules (e.g., `nixos/display/desktop-envs/default.nix` imports COSMIC and niri)

Key module categories:
- **System**: `nixos/` (audio, bootloader, docker, fonts, networking, programs, services, tailscale, time-and-locale, udev)
- **Bootloader**: `nixos/bootloader.nix` (grub, systemd-boot, lanzaboote for Secure Boot)
- **Display**: `nixos/display/` (`hostOptions.display.*`, desktop environments COSMIC and niri with the Dux shell, display managers)
- **Dev tools**: `dev-tools/` (cpp, dart, go, godot, holochain, lua, nix, python, rust, typst, web), enabled with `hostOptions.devTools.<name>.enable`
- **Shared home-manager**: `home-manager-shared/` (git, shells, terminals, theme, vscode, cosmic-de, niri-compositor)
- **User home-manager**: `users/callum/home-manager/` (claude-code, dconf, helix, neovim, shells)

### Custom Options System

Modules define custom options under `hostOptions`. Host configurations (in `hosts/<hostname>/default.nix`) set these options to enable/configure features.

Example from `hosts/MiFW13/default.nix`:
```nix
hostOptions = {
  bootloader = "lanzaboote";
  display.desktopEnvs.niri.enable = true;
  docker.enable = true;
  tailscale.enable = true;
  devTools = {
    nix.enable = true;
    rust.enable = true;
  };
};
```

### Home-manager Integration

Home-manager is configured as a NixOS module (not standalone). The user is defined in `users/callum/default.nix` with the username `callum` as a local variable. Home-manager config for the user is at `home-manager.users.callum`.

Shared home-manager modules read system state through `osConfig` (e.g. `osConfig.hostOptions.display.enabled`, `osConfig.programs.dconf.enable`). Use this to switch features on or off per host.

### WSL Host

The `NixOS-WSL` host uses the `nixos-wsl` input. It disables features that WSL does not support (udev, firewall, network manager, automatic timezone, Tailscale). It also disables home-manager programs that run on Windows instead (Claude Code, VSCode, Neovim plugins) through `home-manager.users.${config.wsl.defaultUser}.programs`. Shared modules detect WSL with `osConfig.wsl.enable or false`.

## Flake Inputs

- **nixpkgs**: nixos-unstable channel
- **home-manager**: User environment manager
- **nixos-wsl**: NixOS on WSL support
- **lanzaboote**: Secure Boot support
- **nixos-hardware**: Hardware-specific configurations
- **dux-plugin-registry**: Plugin registry for the Dux shell
- **nix-vscode-extensions**: VSCode marketplace extensions not in nixpkgs

## Important Conventions

1. **Module pattern**: Each feature module defines options under `hostOptions` and configures services based on those options
2. **Module placement**: Put new configuration in its own module file. Do not add it to an unrelated module
3. **Conditional config**: Use `lib.mkIf` to enable features based on `hostOptions` or `osConfig`
4. **Host overrides**: Use `lib.mkDefault` in shared modules and `lib.mkForce` in host files to override shared values
5. **Bootloader selection**: Three bootloaders are supported via `hostOptions.bootloader`: "grub", "systemd-boot", or "lanzaboote". Set it to `null` to manage the bootloader elsewhere
6. **Module arguments**: Always list module arguments in this order: `{ inputs, pkgs, lib, osConfig, config, ... }:`. Leave out the ones the module does not use
