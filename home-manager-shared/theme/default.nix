{
  inputs,
  pkgs,
  lib,
  osConfig,
  config,
  ...
}:
let
  marketplace =
    inputs.nix-vscode-extensions.extensions.${pkgs.stdenv.hostPlatform.system}.vscode-marketplace;
  kittyThemeFile = name: "${pkgs.kitty-themes}/share/kitty-themes/themes/${name}.conf";
  fonts.monospace = {
    name = "CaskaydiaCove Nerd Font Mono";
    size = 12;
  };
in
{
  # Dux Shell writes the freedesktop color-scheme when it switches between
  # light/dark mode, the following apps automatically detect that change
  xdg.configFile = lib.mkIf osConfig.hostOptions.display.enabled {
    # Dux reads registry themes from this folder
    "dms/themes/catppuccin/theme.json".source =
      "${inputs.dux-plugin-registry}/themes/catppuccin/theme.json";

    # Kitty picks these files by the color-scheme. Dux sets "default" for light
    # mode, which kitty reads as "no preference".
    "kitty/no-preference-theme.auto.conf".source = kittyThemeFile "Catppuccin-Latte";
    "kitty/light-theme.auto.conf".source = kittyThemeFile "Catppuccin-Latte";
    "kitty/dark-theme.auto.conf".source = kittyThemeFile "Catppuccin-Frappe";
  };

  programs.kitty.settings = {
    font_family = fonts.monospace.name;
    font_size = fonts.monospace.size;
  };

  programs.helix.settings.theme = {
    light = "catppuccin_latte";
    dark = "catppuccin_frappe";
  };

  programs.zellij.settings = {
    theme_light = "catppuccin-latte";
    theme_dark = "catppuccin-frappe";
  };

  # Use the terminal's own palette so that bat follows kitty
  programs.bat.config.theme = "ansi";

  programs.neovim.plugins = lib.mkIf config.programs.neovim.enable [
    {
      plugin = pkgs.vimPlugins.catppuccin-nvim;
      type = "lua";
      config = ''
        require('catppuccin').setup {
            background = { light = 'latte', dark = 'frappe' },
        }

        local function apply()
            pcall(vim.cmd.colorscheme, 'catppuccin')
        end
        apply()

        -- Re-apply when the terminal reports a new light or dark background
        local applying = false
        vim.api.nvim_create_autocmd('OptionSet', {
            pattern = 'background',
            callback = function()
                if applying then return end
                applying = true
                vim.schedule(function()
                    apply()
                    applying = false
                end)
            end,
        })
      '';
    }
  ];

  programs.vscode.profiles.default = {
    extensions = [ marketplace.catppuccin.catppuccin-vsc ];
    userSettings = {
      "window.autoDetectColorScheme" = true;
      "workbench.preferredLightColorTheme" = "Catppuccin Latte";
      "workbench.preferredDarkColorTheme" = "Catppuccin Frappé";
      "workbench.colorTheme" = "Catppuccin Frappé"; # Used until the colour scheme is detected
      "editor.fontFamily" = "'${fonts.monospace.name}', monospace";
      "editor.codeLensFontFamily" = "'${fonts.monospace.name}', monospace";
      "editor.fontSize" = fonts.monospace.size;
      "terminal.integrated.fontFamily" = "'${fonts.monospace.name}'";
      "terminal.integrated.fontLigatures.enabled" = true;
    };
  };

  home.pointerCursor = {
    enable = osConfig.hostOptions.display.enabled;
    package = pkgs.rose-pine-cursor;
    name = "BreezeX-RosePineDawn-Linux";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };
}
