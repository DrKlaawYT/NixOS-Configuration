{ pkgs, ... }:

{
  home.packages = with pkgs; [
    spicetify-cli
  ];

  xdg.configFile."spicetify".source = ./config;
}
