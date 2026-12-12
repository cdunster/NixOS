{ ... }: {
  imports = [
    ./claude-code
    ./dconf.nix
    ./helix.nix
    ./neovim
    ./shells
  ];

  config = {
    # User-specific git settings
    programs.git.settings.user = {
      name = "Callum Dunster";
      email = "cdunster@users.noreply.github.com";
    };
  };
}
