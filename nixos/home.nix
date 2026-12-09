{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.caelestia-shell.homeManagerModules.default
  ];

  programs.caelestia = {
    enable = true;
    cli.enable = true;   # adds the caelestia CLI to your PATH
  };

programs.kitty = {
  enable = true;

  themeFile = "Catppuccin-Mocha";   # built-in kitty theme, no download needed

  font = {
    name = "JetBrainsMono Nerd Font";
    size = 11;
    package = pkgs.nerd-fonts.jetbrains-mono;
  };

    settings = {
      background_opacity = "0.85";
      window_padding_width = 12;
      confirm_os_window_close = 0;

      cursor_shape = "beam";
      cursor_blink_interval = 0;

      tab_bar_style = "powerline";
      tab_powerline_style = "round";

      hide_window_decorations = "yes";
      enable_audio_bell = "no";

      shell = "zsh";
    };
  };

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history.size = 10000;

    shellAliases = {
      rebuild = "sudo nixos-rebuild switch --flake /etc/nixos#nixos-rob";
    };
  };

  home.username = "rob";
  home.homeDirectory = "/home/rob";
  home.stateVersion = "26.11";
}
