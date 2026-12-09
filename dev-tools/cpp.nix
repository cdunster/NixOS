{ lib, config, pkgs, inputs, ... }: {
  options.hostOptions.devTools.cpp = with lib; {
    enable = mkEnableOption "Enable the tooling for C and C++ development";
  };

  config =
    let
      cfg = config.hostOptions.devTools.cpp;
      marketplace = inputs.nix-vscode-extensions.extensions.${pkgs.stdenv.hostPlatform.system}.vscode-marketplace;
    in
    lib.mkIf cfg.enable {
      home-manager.sharedModules = [
        {
          home.packages = with pkgs; [
            clang # Modern C/C++ compiler
          ];

          programs.helix.extraPackages = with pkgs; [
            clang-tools # C/C++ LSP
          ];

          programs.neovim.extraPackages = with pkgs; [
            clang-tools # C/C++ LSP
            lldb # Debugger (lldb-dap)
            llvm # Compiler tools (llvm-symbolizer)
          ];

          programs.vscode.profiles.default.extensions = with pkgs.vscode-extensions; [
            # C and C++ language support, debugging and tooling
            ms-vscode.cpptools
            ms-vscode.cmake-tools
            marketplace.ms-vscode.cpptools-themes

            # Generate Doxygen comments
            marketplace.cschlosser.doxdocgen

            # Native debugger using LLDB
            vadimcn.vscode-lldb
          ];
        }
      ];
    };
}
