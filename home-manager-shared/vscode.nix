{ inputs, pkgs, lib, osConfig, ... }:
let
  isDuxShellEnabled = osConfig.programs.dux-shell.enable;
  marketplace = inputs.nix-vscode-extensions.extensions.${pkgs.stdenv.hostPlatform.system}.vscode-marketplace;
  dmsTheme = marketplace.danklinux.dms-theme;
in
{
  # The popular text editor from Microslop
  programs.vscode = {
    enable = true;

    # VSCode only detects the keyring if it's GNOME, so set it manually
    package = pkgs.vscode.override {
      commandLineArgs = "--password-store=gnome-libsecret";
    };

    profiles.default = {
      # Nix controls the versions, so VSCode must not install its own updates
      enableUpdateCheck = false;
      enableExtensionUpdateCheck = false;

      userSettings = {
        "workbench.colorTheme" = lib.mkIf isDuxShellEnabled (lib.mkForce "Dynamic Base16 DankShell");

        "window.newWindowProfile" = "Default";

        "editor.formatOnSave" = true;

        # The menu mnemonics `Alt+<key>` take priority before custom keybinds like `Alt+h` for pane focus
        "window.enableMenuBarMnemonics" = false;

        "chat.disableAIFeatures" = true;
        "chat.titleBar.openInAgentsWindow.enabled" = false;

        "claudeCode.hideOnboarding" = true;
        "claudeCode.newLook" = true;
        "claudeCode.preferredLocation" = "sidebar";
        "claudeCode.openSessionsInActiveGroup" = true;

        "vim.leader" = " ";
        "vim.useSystemClipboard" = true;
        "vim.easymotion" = true;
        "vim.camelCaseMotion.enable" = true;
        "vim.highlightedyank.enable" = true;
        "vim.joinspaces" = false;
        "vim.replaceWithRegister" = true;
        "vim.smartRelativeLine" = true;
        "vim.sneak" = true;
      };

      keybindings = [
        # Vim-style pane focus movement
        { key = "alt+h"; command = "workbench.action.navigateLeft"; }
        { key = "alt+j"; command = "workbench.action.navigateDown"; }
        { key = "alt+k"; command = "workbench.action.navigateUp"; }
        { key = "alt+l"; command = "workbench.action.navigateRight"; }

        # Arrow-keys focus movement
        { key = "alt+left"; command = "workbench.action.navigateLeft"; }
        { key = "alt+down"; command = "workbench.action.navigateDown"; }
        { key = "alt+up"; command = "workbench.action.navigateUp"; }
        { key = "alt+right"; command = "workbench.action.navigateRight"; }

        # Directional navigation does not leave webviews in the sidebars
        { key = "alt+h"; command = "workbench.action.focusFirstEditorGroup"; when = "auxiliaryBarVisible && !editorTextFocus && !terminalFocus && !sideBarFocus && !panelFocus"; }
        { key = "alt+l"; command = "workbench.action.focusFirstEditorGroup"; when = "sideBarVisible && !editorTextFocus && !terminalFocus && !sideBarFocus && !panelFocus"; }
        { key = "alt+left"; command = "workbench.action.focusFirstEditorGroup"; when = "auxiliaryBarVisible && !editorTextFocus && !terminalFocus && !sideBarFocus && !panelFocus"; }
        { key = "alt+right"; command = "workbench.action.focusFirstEditorGroup"; when = "sideBarVisible && !editorTextFocus && !terminalFocus && !sideBarFocus && !panelFocus"; }
      ];

      extensions = with pkgs.vscode-extensions; [
        # Vim emulation in VSCode
        vscodevim.vim

        # C and C++ language support, debugging and tooling
        ms-vscode.cpptools
        ms-vscode.cmake-tools
        marketplace.ms-vscode.cpptools-themes

        # Generate Doxygen comments
        marketplace.cschlosser.doxdocgen

        # Native debugger using LLDB
        vadimcn.vscode-lldb

        # Spell checker for source code
        tekumara.typos-vscode

        # Git history and blame inside the editor
        eamodio.gitlens

        # Markdown style checks
        davidanson.vscode-markdownlint

        # Manage git worktrees inside VSCode directly
        marketplace.gitworktrees.git-worktrees

        # Claude Code inside VSCode
        anthropic.claude-code

        # Remote development over SSH
        ms-vscode-remote.remote-ssh

        # Remote development through tunnels
        marketplace.ms-vscode.remote-server
      ];
    };
  };

  # The Dux Shell theme for VSCode. Dux Shell writes the generated colours into the extension
  # folder and only finds it with a version suffix, so it needs a writable copy, not a store link.
  home.activation.dmsVscodeTheme = lib.mkIf isDuxShellEnabled (lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    extensionsDir="$HOME/.vscode/extensions"
    target="$extensionsDir/danklinux.dms-theme-${dmsTheme.version}"

    for old in "$extensionsDir"/danklinux.dms-theme-*; do
      [ -e "$old" ] && [ "$old" != "$target" ] && run rm -rf "$old"
    done

    if [ ! -d "$target" ]; then
      run mkdir -p "$extensionsDir"
      run cp -r --no-preserve=mode ${dmsTheme}/share/vscode/extensions/danklinux.dms-theme "$target"
    fi
  '');
}
