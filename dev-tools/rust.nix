{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.hostOptions.devTools.rust = with lib; {
    enable = mkEnableOption "Enable the tooling for Rust development";
  };

  config =
    let
      cfg = config.hostOptions.devTools.rust;
    in
    lib.mkIf cfg.enable {
      home-manager.sharedModules = [
        {
          programs.helix.extraPackages = with pkgs; [
            rust-analyzer # Rust LSP
          ];

          programs.neovim = {
            extraPackages = with pkgs; [
              rust-analyzer # Rust LSP
              lldb # Debugger (lldb-dap)
              llvm # Compiler tools (llvm-symbolizer)
            ];
            plugins = with pkgs.vimPlugins; [
              rustaceanvim # Advanced LSP features for Rust
            ];
          };

          programs.vscode.profiles.default.extensions = with pkgs.vscode-extensions; [
            # Native debugger using LLDB
            vadimcn.vscode-lldb
          ];
        }
      ];
    };
}
