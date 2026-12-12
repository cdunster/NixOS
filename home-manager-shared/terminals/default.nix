{ lib, osConfig, ... }: {
  imports = [
    # Utilities and tooling for multiple terminals
    ./utils/zellij.nix

    ./kitty.nix
  ];

  xdg.terminal-exec = lib.mkIf osConfig.hostOptions.display.enabled {
    enable = true;
    settings.default = [
      "kitty.desktop"
    ];
  };
}
