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

  services = {
    hermes-agent = {
      enable = true;
      addToSystemPackages = true;
      workingDirectory = "/var/lib/hermes/workspace";
      settings.model = {
        provider = "openai-codex";
        default = "gpt-6.3-astra";
        base_url = "https://chatgpt.com/backend-api/codex";
      };

      settings.terminal = {
        backend = "local";
        cwd = ".";
        timeout = 180;
      };
    };
  };

  programs = {
    ydotool.enable = true;
  };

  environment.systemPackages = with pkgs; [
    signal-desktop
    telegram-desktop
    vencord
    whatsapp-electron
    prismlauncher
    vinegar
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
    # inputs.drift.packages.${pkgs.stdenv.hostPlatform.system}.default
    gnome-boxes
    pinta
    kdePackages.kolourpaint
    kdePackages.kdenlive
    kdePackages.okular
    mixxx
    gh
    tea
    lxqt.pavucontrol-qt
    easyeffects
    texliveFull
    chess-tui
    stockfish
    heroic
    sunshine
    moonlight-qt
    android-tools
    scrcpy
    ryubing
    supertuxkart
    godot
    ani-cli
    chatgpt
    ydotool
    antimicrox
  ];

  systemd.tmpfiles.rules = [
    "a+ /home/drklaaw - - - - u:hermes:--x,m::--x"
    "a+ \"/home/drklaaw/human beings in our year\" - - - - u:hermes:rwx,m::rwx"
    "a+ \"/home/drklaaw/human beings in our year/agent-notes.txt\" - - - - u:hermes:rw,m::rw"
  ];

  environment.sessionVariables.XDG_DATA_DIRS = [
    "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
    "/run/current-system/sw/share"
  ];
}
