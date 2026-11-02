{ inputs, config, lib, pkgs, ... }:

{
  imports = [
    ./modules/nvim
    ./modules/dms
    ./modules/zsh
    ./modules/alacritty
    ./modules/niri
    ./modules/gtk
    ./modules/fetch
    inputs.areofyl-fetch.homeManagerModules.default
  ];

  home = {
    username = "drklaaw";
    homeDirectory = "/home/drklaaw";
    stateVersion = "unstable";
  };

  programs = {
    git = {
      enable = true;
      settings.drklaaw = {
        name = "Lucas Zabolotskyy";
        email = "luc.zabol@proton.me";
      };
    };
    neovim.enable = true;
  };
}
