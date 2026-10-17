{ pkgs, ... }:

{
  programs.alacritty = {
    enable = true;
  };

  xdg.configFile."alacritty/alacritty.toml".source = ./config/alacritty.toml;
}
