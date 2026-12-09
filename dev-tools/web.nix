{ lib, config, pkgs, ... }: {
  options.hostOptions.devTools.web = with lib; {
    enable = mkEnableOption "Enable the tooling for web development (HTML, CSS, JSON, TypeScript, JavaScript, Svelte, Tailwind)";
  };

  config =
    let
      cfg = config.hostOptions.devTools.web;
    in
    lib.mkIf cfg.enable {
      home-manager.sharedModules = [
        {
          programs.helix.extraPackages = with pkgs; [
            vscode-langservers-extracted # HTML/CSS/JSON/ESLint LSPs
          ];

          programs.neovim.extraPackages = with pkgs; [
            vscode-langservers-extracted # HTML/CSS/JSON/ESLint LSPs
            typescript-language-server # TypeScript and JavaScript LSP
            biome # TypeScript formatting and linting
            svelte-language-server # Svelte (JS framework) LSP
            tailwindcss-language-server # Tailwind CSS framework LSP
          ];
        }
      ];
    };
}
