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
    ./modules/yazi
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
      pear-desktop
      tutanota-desktop
      protonmail-desktop
    ]) ++ [
      inputs.ratune.packages.${pkgs.pkgs.stdenv.hostPlatform.system}.ratune
      asciiTris
    ];
    sessionVariables.NIXOS_OZONE_WL = "1";
    sessionPath = [
      "$HOME/.local/bin"
      "$HOME/AppImages"
    ];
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
