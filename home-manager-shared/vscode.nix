{
  inputs,
  pkgs,
  lib,
  ...
}:
let
  marketplace =
    inputs.nix-vscode-extensions.extensions.${pkgs.stdenv.hostPlatform.system}.vscode-marketplace;
in
{
  # The popular text editor from Microslop
  programs.vscode = {
    enable = lib.mkDefault true;

    # VSCode only detects the keyring if it's GNOME, so set it manually
    package = pkgs.vscode.override {
      commandLineArgs = "--password-store=gnome-libsecret";
    };

    profiles.default = {
      # Nix controls the versions, so VSCode must not install its own updates
      enableUpdateCheck = false;
      enableExtensionUpdateCheck = false;

      userSettings = {
        "window.newWindowProfile" = "Default";
        "workbench.startupEditor" = "none";

        "editor.formatOnSave" = true;
        "editor.minimap.enabled" = false;
        "editor.renderWhitespace" = "all";

        # The menu mnemonics `Alt+<key>` take priority before custom keybinds like `Alt+h` for pane focus
        "window.enableMenuBarMnemonics" = false;

        "chat.disableAIFeatures" = true;
        "chat.titleBar.openInAgentsWindow.enabled" = false;

        "claudeCode.hideOnboarding" = true;
        "claudeCode.newLook" = true;
        "claudeCode.preferredLocation" = "sidebar";
        "claudeCode.openSessionsInActiveGroup" = true;
        "claudeCode.attachOpenFile" = false;

        "git.autofetch" = true;

        "vim.useSystemClipboard" = true;
        "vim.easymotion" = true;
        "vim.camelCaseMotion.enable" = true;
        "vim.highlightedyank.enable" = true;
        "vim.joinspaces" = false;
        "vim.replaceWithRegister" = true;
        "vim.smartRelativeLine" = true;

        "vim.normalModeKeyBindings" = [
          {
            before = [ "w" ];
            after = [
              "<leader>"
              "w"
            ];
          }
          {
            before = [ "b" ];
            after = [
              "<leader>"
              "b"
            ];
          }
          {
            before = [ "e" ];
            after = [
              "<leader>"
              "e"
            ];
          }
        ];
        "vim.normalModeKeyBindingsNonRecursive" = [
          {
            before = [
              "<space>"
              "f"
            ];
            commands = [ "workbench.action.quickOpen" ];
          }
          {
            before = [
              "<space>"
              "/"
            ];
            commands = [ "workbench.action.findInFiles" ];
          }
          {
            before = [
              "<space>"
              "b"
            ];
            commands = [ "workbench.action.showAllEditors" ];
          }
          {
            before = [
              "<space>"
              "z"
            ];
            commands = [ "workbench.action.toggleZenMode" ];
          }

          {
            before = [
              "g"
              "y"
            ];
            commands = [ "editor.action.goToTypeDefinition" ];
          }
          {
            before = [
              "g"
              "i"
            ];
            commands = [ "editor.action.goToImplementation" ];
          }
          {
            before = [
              "g"
              "r"
            ];
            commands = [ "editor.action.goToReferences" ];
          }

          {
            before = [ "K" ];
            commands = [ "editor.action.showHover" ];
          }

          {
            before = [
              "]"
              "d"
            ];
            commands = [ "editor.action.marker.next" ];
          }
          {
            before = [
              "["
              "d"
            ];
            commands = [ "editor.action.marker.prev" ];
          }
          {
            before = [
              "]"
              "g"
            ];
            commands = [ "workbench.action.editor.nextChange" ];
          }
          {
            before = [
              "["
              "g"
            ];
            commands = [ "workbench.action.editor.previousChange" ];
          }

          {
            before = [
              "<space>"
              "c"
              "r"
            ];
            commands = [ "editor.action.rename" ];
          }
          {
            before = [
              "<space>"
              "c"
              "a"
            ];
            commands = [ "editor.action.quickFix" ];
          }
          {
            before = [
              "<space>"
              "c"
              "o"
            ];
            commands = [ "workbench.action.gotoSymbol" ];
          }
          {
            before = [
              "<space>"
              "c"
              "s"
            ];
            commands = [ "workbench.action.gotoSymbol" ];
          }
          {
            before = [
              "<space>"
              "c"
              "d"
            ];
            commands = [ "workbench.actions.view.problems" ];
          }
          {
            before = [
              "<space>"
              "c"
              "w"
              "d"
            ];
            commands = [ "workbench.actions.view.problems" ];
          }
          {
            before = [
              "<space>"
              "c"
              "w"
              "s"
            ];
            commands = [ "workbench.action.showAllSymbols" ];
          }

          {
            before = [
              "<space>"
              "g"
              "g"
            ];
            commands = [ "workbench.view.scm" ];
          }
          {
            before = [
              "<space>"
              "g"
              "P"
            ];
            commands = [ "git.push" ];
          }
          {
            before = [
              "<space>"
              "g"
              "S"
            ];
            commands = [ "git.stage" ];
          }
          {
            before = [
              "<space>"
              "g"
              "R"
            ];
            commands = [ "git.clean" ];
          }
          {
            before = [
              "<space>"
              "g"
              "d"
            ];
            commands = [ "git.openChange" ];
          }
          {
            before = [
              "<space>"
              "g"
              "s"
            ];
            commands = [ "git.stageSelectedRanges" ];
          }
          {
            before = [
              "<space>"
              "g"
              "u"
            ];
            commands = [ "git.unstageSelectedRanges" ];
          }
          {
            before = [
              "<space>"
              "g"
              "r"
            ];
            commands = [ "git.revertSelectedRanges" ];
          }
          {
            before = [
              "<space>"
              "g"
              "p"
            ];
            commands = [ "editor.action.dirtydiff.next" ];
          }

          {
            before = [
              "<space>"
              "t"
              "r"
            ];
            commands = [ "workbench.action.tasks.runTask" ];
          }
          {
            before = [
              "<space>"
              "t"
              "t"
            ];
            commands = [ "workbench.action.tasks.showTasks" ];
          }
        ];
        "vim.visualModeKeyBindingsNonRecursive" = [
          # Keep the selection after changing the indent
          {
            before = [ "<" ];
            after = [
              "<"
              "g"
              "v"
            ];
          }
          {
            before = [ ">" ];
            after = [
              ">"
              "g"
              "v"
            ];
          }

          {
            before = [
              "<space>"
              "g"
              "s"
            ];
            commands = [ "git.stageSelectedRanges" ];
          }
          {
            before = [
              "<space>"
              "g"
              "r"
            ];
            commands = [ "git.revertSelectedRanges" ];
          }
        ];
        "vim.visualModeKeyBindings" = [
          {
            before = [ "w" ];
            after = [
              "<leader>"
              "w"
            ];
          }
          {
            before = [ "b" ];
            after = [
              "<leader>"
              "b"
            ];
          }
          {
            before = [ "e" ];
            after = [
              "<leader>"
              "e"
            ];
          }
        ];
        "vim.operatorPendingModeKeyBindings" = [
          {
            before = [ "w" ];
            after = [
              "<leader>"
              "w"
            ];
          }
          {
            before = [ "b" ];
            after = [
              "<leader>"
              "b"
            ];
          }
          {
            before = [ "e" ];
            after = [
              "<leader>"
              "e"
            ];
          }
        ];
      };

      keybindings = [
        # Vim-style pane focus movement
        {
          key = "alt+h";
          command = "workbench.action.navigateLeft";
        }
        {
          key = "alt+j";
          command = "workbench.action.navigateDown";
        }
        {
          key = "alt+k";
          command = "workbench.action.navigateUp";
        }
        {
          key = "alt+l";
          command = "workbench.action.navigateRight";
        }

        # Arrow-keys focus movement
        {
          key = "alt+left";
          command = "workbench.action.navigateLeft";
        }
        {
          key = "alt+down";
          command = "workbench.action.navigateDown";
        }
        {
          key = "alt+up";
          command = "workbench.action.navigateUp";
        }
        {
          key = "alt+right";
          command = "workbench.action.navigateRight";
        }

        # Directional navigation does not leave webviews in the sidebars
        {
          key = "alt+h";
          command = "workbench.action.focusFirstEditorGroup";
          when = "auxiliaryBarVisible && !editorTextFocus && !terminalFocus && !sideBarFocus && !panelFocus";
        }
        {
          key = "alt+l";
          command = "workbench.action.focusFirstEditorGroup";
          when = "sideBarVisible && !editorTextFocus && !terminalFocus && !sideBarFocus && !panelFocus";
        }
        {
          key = "alt+left";
          command = "workbench.action.focusFirstEditorGroup";
          when = "auxiliaryBarVisible && !editorTextFocus && !terminalFocus && !sideBarFocus && !panelFocus";
        }
        {
          key = "alt+right";
          command = "workbench.action.focusFirstEditorGroup";
          when = "sideBarVisible && !editorTextFocus && !terminalFocus && !sideBarFocus && !panelFocus";
        }

        # Toggle the sidebars and the panel
        {
          key = "alt+shift+h";
          command = "workbench.action.toggleSidebarVisibility";
        }
        {
          key = "alt+shift+j";
          command = "workbench.action.togglePanel";
        }
        {
          key = "alt+shift+l";
          command = "workbench.action.toggleAuxiliaryBar";
        }

        # Vim-style movement through quick open, suggestion and parameter hint lists
        {
          key = "ctrl+j";
          command = "workbench.action.quickOpenSelectNext";
          when = "inQuickOpen";
        }
        {
          key = "ctrl+k";
          command = "workbench.action.quickOpenSelectPrevious";
          when = "inQuickOpen";
        }
        {
          key = "ctrl+j";
          command = "selectNextSuggestion";
          when = "suggestWidgetMultipleSuggestions && suggestWidgetVisible && textInputFocus";
        }
        {
          key = "ctrl+k";
          command = "selectPrevSuggestion";
          when = "suggestWidgetMultipleSuggestions && suggestWidgetVisible && textInputFocus";
        }
        {
          key = "ctrl+l";
          command = "acceptSelectedSuggestion";
          when = "suggestWidgetMultipleSuggestions && suggestWidgetVisible && textInputFocus";
        }
        {
          key = "ctrl+j";
          command = "showNextParameterHint";
          when = "editorFocus && parameterHintsMultipleSignatures && parameterHintsVisible";
        }
        {
          key = "ctrl+k";
          command = "showPrevParameterHint";
          when = "editorFocus && parameterHintsMultipleSignatures && parameterHintsVisible";
        }
      ];

      extensions = with pkgs.vscode-extensions; [
        # Vim emulation in VSCode
        vscodevim.vim

        # Spell checker for source code
        tekumara.typos-vscode

        # Markdown style checks
        davidanson.vscode-markdownlint

        # Manage GitHub action workflows and runs directly in VSCode
        github.vscode-github-actions

        # Manage git worktrees inside VSCode directly
        marketplace.gitworktrees.git-worktrees

        # Claude Code inside VSCode
        anthropic.claude-code

        # Automatically load direnv environments for the workspace
        mkhl.direnv

        # Remote development over SSH
        ms-vscode-remote.remote-ssh

        # Remote development through tunnels
        marketplace.ms-vscode.remote-server
      ];
    };
  };
}
