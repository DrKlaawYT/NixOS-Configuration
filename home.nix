{ inputs, config, lib, pkgs, ... }:

let
  asciiTris = pkgs.rustPlatform.buildRustPackage {
    pname = "ascii-tris";
    version = "unstable";
    src = inputs.ascii-tris;
    cargoLock.lockFile = "${inputs.ascii-tris}/Cargo.lock";
  };
in 

{
  imports = [
    ./modules/nvim
    ./modules/dms
    ./modules/zsh
    ./modules/ghostty
    ./modules/niri
    ./modules/gtk
    ./modules/fetch
    ./modules/ratune
    ./modules/xremap
    inputs.areofyl-fetch.homeManagerModules.default
    inputs.ratune.homeManagerModules.default
  ];

  home = {
    username = "drklaaw";
    homeDirectory = "/home/drklaaw";
    stateVersion = "26.05";
    packages = (with pkgs; [
      ydotool
      (callPackage ./packages/lemon-studio.nix {})
      inputs.ytm-player.packages.${pkgs.stdenv.hostPlatform.system}.default
    ]) ++ [
      inputs.ratune.packages.${pkgs.pkgs.stdenv.hostPlatform.system}.ratune
      asciiTris
    ];
    xdg.desktopEntries.chatgpt = {
      name = "ChatGPT";
      comment = "ChatGPT by OpenAI";
      exec = "env NIXOS_OZONE_WL=1 chatgpt %U";
      icon = "chatgpt";
      terminal = false;
      categories = [ "Utility" "Development" ];
    };
  };

  programs = {
    git = {
      enable = true;
      settings.user = {
        name = "Lucas Zabolotskyy";
        email = "luc.zabol@proton.me";
      };
    };

    gh = {
      enable = true;
      gitCredentialHelper.enable = true;
    };
    neovim.enable = true;
  };
}
