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
    inputs.horizon-rust.homeManagerModules.default
  ];

  home = {
    username = "drklaaw";
    homeDirectory = "/home/drklaaw";
    stateVersion = "26.05";
    packages = with pkgs; [
      ydotool
    ];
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
