{ inputs, pkgs, ... }:

{
  imports = [
      ./hardware-configuration.nix
      inputs.hermes-agent.nixosModules.default
  ];

  networking = {
    hostName = "hp";
    networkmanager.enable = true;
  };

  services.hermes-agent = {
    enable = true;
    addToSystemPackages = true;
    workingDirectory = "/var/lib/hermes/workspace";
    settings.model = {
      provider = "nous";
      default = "stepfun/step-3.7-flash:free";
    };
    environmentFiles = [ config.sops.secrets."hermes-env".path ];

    settings.terminal = {
      backend = "local";
      cwd = ".";
      timeout = 180;
    };
  };

  environment.systemPackages = with pkgs; [
    signal-desktop
    telegram-desktop
    discord
    whatsapp-electron
    prismlauncher
    lavat
    tor-browser
    librewolf
    filezilla
    jellyfin-desktop
    upower
    cmatrix
    obs-studio
    gpu-screen-recorder-gtk
    obsidian
    spotify
    aonsoku
    cmus
    inputs.drift.packages.${pkgs.stdenv.hostPlatform.system}.default
    gnome-boxes
    kdePackages.kolourpaint
    kdePackages.kdenlive
    kdePackages.okular
    mixxx
    gh
    tea
    lxqt.pavucontrol-qt
    texliveFull
    chess-tui
    stockfish
    heroic
    sunshine
    moonlight-qt
    android-tools
    ryubing
    supertuxkart
    godot
  ];

  environment.sessionVariables.XDG_DATA_DIRS = [
    "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
    "/run/current-system/sw/share"
  ];
}
