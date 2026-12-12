{
  pkgs,
  lib,
  config,
  ...
}:
{
  config = {
    programs.fish = {
      plugins = [
        {
          # Completions for direnv (and others).
          name = "fish-completions";
          src = pkgs.fetchFromGitHub {
            owner = "etcusrvar";
            repo = "fish-completions";
            rev = "master";
            sha256 = "ouqtaf22Wji57yULCxxTiisW7zkKRPOeZSkhdPQ+i1o=";
          };
        }
      ];
      functions = {
        _fzf_live_grep = {
          body = ''
            set _rg_cmd "rg --column --line-number --no-heading --color=always --smart-case"
            set _query (commandline --current-token)
            set _fzf (FZF_DEFAULT_COMMAND="$_rg_cmd '$_query'" \
                fzf \
                --ansi \
                --disabled \
                --query $_query \
                --bind "change:reload:sleep 0.1; $_rg_cmd {q} || true" \
                --delimiter : \
                --preview 'bat {1} --color=always --highlight-line {2}' \
                --preview-window '+{2}+3/3,~3')
            set _fzf (string split : $_fzf)

            commandline --function repaint
            commandline --replace ""

            if test -n "$_fzf[1]"
                nvim +$_fzf[2] $_fzf[1]
            end
          '';
        };
        _zoxide_zi = {
          body = ''
            zi

            commandline --function repaint
            commandline --replace ""
          '';
        };
        lf = {
          description = "If file; print content to stdout, else list directory.";
          argumentNames = "path";
          body = ''
            if test -z $path
              ll .
            else if test -f $path
              bat $path
            else if test -d $path
              ll $path
            end
          '';
        };
      };
      interactiveShellInit = lib.mkMerge [
        # Start Zellij when fish opens in kitty or a Windows Terminal (WSL)
        (lib.mkIf config.programs.zellij.enable (
          lib.mkBefore ''
            if not set -q ZELLIJ; and not set -q SSH_TTY
                and begin; test "$TERM" = xterm-kitty; or set -q WT_SESSION; end
                exec zellij -l welcome
            end
          ''
        ))
        ''
          # Let terminal-based pinentry (e.g. on WSL) prompt for the GPG passphrase
          set -gx GPG_TTY (tty)
        ''
      ];
      shellInit = ''
        set -g fish_greeting ""

        bind \cp _zoxide_zi
      ''
      # Live grep opens the selected match in Neovim
      + lib.optionalString config.programs.neovim.enable ''
        bind \cg _fzf_live_grep
      '';
    };
  };
}
