{ lib, config, pkgs, ... }: {
  options.hostOptions.devTools.nix = with lib; {
    enable = mkEnableOption "Enable the tooling for Nix development";
  };

  config =
    let
      cfg = config.hostOptions.devTools.nix;
    in
    lib.mkIf cfg.enable {
      home-manager.sharedModules = [
        {
          home.packages = with pkgs; [
            nixpkgs-fmt # Format Nix files the nixpkgs way
          ];

          programs.helix.extraPackages = with pkgs; [
            nixd # Nix LSP
          ];

          programs.neovim.extraPackages = with pkgs; [
            nixd # Nix LSP
          ];
        }
      ];
    };
}
