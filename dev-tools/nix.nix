{ pkgs, lib, config, ... }: {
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
            nixfmt # The official new Nix formatter
            nixd # Nix LSP on the PATH, for editors that don't take their own packages
          ];

          programs.helix.extraPackages = with pkgs; [
            nixd # Nix LSP
          ];

          programs.neovim.extraPackages = with pkgs; [
            nixd # Nix LSP
          ];

          programs.vscode.profiles.default = {
            extensions = with pkgs.vscode-extensions; [
              jnoortheen.nix-ide # Nix language support, using nixd as the LSP
            ];

            userSettings = {
              "nix.enableLanguageServer" = true;
              "nix.serverPath" = "nixd";
            };
          };
        }
      ];
    };
}
