{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  networking = {
    hostName = "hp";
    networkmanager.enable = true;
  };

  environment.systemPackages = with pkgs; [
    signal-desktop
    telegram-desktop
    prismlauncher
    lavat
    tor-browser
    librewolf
    filezilla
    jellyfin-desktop
    upower
    cmatrix
    obs-studio
    obsidian
    spotify
    spicetify-cli
    gnome-boxes
    kdePackages.kolourpaint
    kdePackages.kdenlive
    kdePackages.okular
    mixxx
    gh
    tea
    pavucontrol
  ];

}
