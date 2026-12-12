{
  pkgs,
  lib,
  config,
  ...
}:
{
  config = lib.mkIf config.hostOptions.display.enabled {
    fonts = {
      packages = with pkgs; [
        nerd-fonts.caskaydia-cove
        noto-fonts-color-emoji
      ];

      fontconfig.defaultFonts = {
        serif = [ "CaskaydiaCove Nerd Font Propo" ];
        sansSerif = [ "CaskaydiaCove Nerd Font Propo" ];
        monospace = [ "CaskaydiaCove Nerd Font Mono" ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
  };
}
