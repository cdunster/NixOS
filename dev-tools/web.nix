{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.hostOptions.devTools.web = with lib; {
    enable = mkEnableOption "Enable the tooling for web development (HTML, CSS, JSON, TypeScript, JavaScript, Svelte, Tailwind)";
  };

  config =
    let
      cfg = config.hostOptions.devTools.web;
    in
    lib.mkIf cfg.enable {
      home-manager.sharedModules = [
        ({ config, ... }: {
          programs.claude-code = {
            plugins.sveltejs-ai-tools = pkgs.fetchFromGitHub {
              owner = "sveltejs";
              repo = "ai-tools";
              rev = "5c3ad9bac30f332e3e539d0a36a2c7822c44def2";
              sparseCheckout = [ "plugins/claude/svelte" ];
              hash = "sha256-trTg14wNl9piByXxZ5gI5oSJzJZwAbKq+Ag0jOUjsWo=";
            };
            mcpServers.flowbite-svelte = {
              command = "node";
              args = [ "${config.home.homeDirectory}/repos/flowbite-svelte-mcp/build/server.js" ];
            };
          };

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
        })
      ];
    };
}
