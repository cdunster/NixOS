{ lib, config, ... }:
let
  isNeovimEnabled = config.programs.neovim.enable;
  isHelixEnabled = config.programs.helix.enable;
in
{
  config = {
    programs.fish = {
      enable = true;
      functions = {
        _fzf_open_file_nvim = lib.mkIf isNeovimEnabled {
          body = ''
            set _selected (fzf --multi --preview="bat {1} --color=always" --header="Open in nvim:")
            if test -n "$_selected"
                nvim $_selected
            end

            commandline --function repaint
          '';
        };
        _open_neovim = lib.mkIf isNeovimEnabled {
          body = ''
            if test -e Session.vim
                nvim -S Session.vim
            else if test -e ../Session.vim
                nvim -S ../Session.vim
            else
              read -n 1 -l -P 'No Session.vim found, create one? [Y/n] ' _answer
              commandline --function repaint

              switch $_answer
                  case "" Y y
                      nvim -c Obsession
              end
            end
          '';
        };
        _open_helix = lib.mkIf isHelixEnabled {
          body = "hx .";
        };
      };
      shellInit =
        lib.optionalString isNeovimEnabled ''
          bind \cf _fzf_open_file_nvim
          bind \cn _open_neovim
        ''
        + lib.optionalString isHelixEnabled ''
          bind \ch _open_helix
        '';
    };
  };
}
