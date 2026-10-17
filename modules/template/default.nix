{ pkgs, ... }:

{
  programs.template = {
    enable = true;
  };

  xdg.configFile."template".source = ./config;
}
